import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/entities/enums.dart';
import '../../../../core/entities/user_role.dart';
import '../../../../core/data/user_data_store.dart';
import '../../domain/entities/user_profile.dart';
import '../cubit/profile_cubit.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../../injection_container.dart' as di;
import 'home_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _pageController = PageController();
  int _currentPage = 0;
  
  // Form data
  double _weight = 70;
  double _height = 170;
  int _age = 25;
  Gender? _gender;
  FitnessGoal _fitnessGoal = FitnessGoal.maintain;
  ActivityLevel _activityLevel = ActivityLevel.moderate;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage(BuildContext blocContext) {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _saveProfile(blocContext);
    }
  }

  void _saveProfile(BuildContext blocContext) {
    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      final email = authState.user.email;
      
      // Calculate BMI
      final heightInMeters = _height / 100;
      final bmi = _weight / (heightInMeters * heightInMeters);
      
      // Calculate BMR (Mifflin-St Jeor)
      int bmr;
      if (_gender == Gender.male) {
        bmr = (10 * _weight + 6.25 * _height - 5 * _age + 5).round();
      } else {
        bmr = (10 * _weight + 6.25 * _height - 5 * _age - 161).round();
      }
      
      // Calculate TDEE
      double activityMultiplier;
      switch (_activityLevel) {
        case ActivityLevel.sedentary:
          activityMultiplier = 1.2;
          break;
        case ActivityLevel.light:
          activityMultiplier = 1.375;
          break;
        case ActivityLevel.moderate:
          activityMultiplier = 1.55;
          break;
        case ActivityLevel.active:
          activityMultiplier = 1.725;
          break;
        case ActivityLevel.veryActive:
          activityMultiplier = 1.9;
          break;
      }
      final tdee = (bmr * activityMultiplier).round();
      
      // Calculate daily calorie target based on goal
      int dailyCalorieTarget;
      switch (_fitnessGoal) {
        case FitnessGoal.loseWeight:
          dailyCalorieTarget = tdee - 500;
          break;
        case FitnessGoal.gainMuscle:
          dailyCalorieTarget = tdee + 300;
          break;
        case FitnessGoal.maintain:
          dailyCalorieTarget = tdee;
          break;
      }
      
      // Create user profile data and save to UserDataStore
      final profileData = UserProfileData(
        email: email,
        displayName: authState.user.displayName ?? email.split('@').first,
        role: authState.user.role ?? UserRole.free,
        photoUrl: null,
        age: _age,
        gender: _gender ?? Gender.male,
        weight: _weight,
        height: _height,
        fitnessGoal: _fitnessGoal,
        activityLevel: _activityLevel,
        workoutsCompleted: 0,
        totalCaloriesBurned: 0,
        currentStreak: 0,
        memberSince: DateTime.now(),
        bmi: bmi,
        bmr: bmr,
        tdee: tdee,
        dailyCalorieTarget: dailyCalorieTarget,
        weightHistory: [_weight],
      );
      
      UserDataStore.createNewUser(email, profileData);
      
      // Navigate to home
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<ProfileCubit>(),
      child: Builder(
        builder: (blocContext) {
          return Scaffold(
            body: Container(
              decoration: BoxDecoration(
                gradient: blocContext.backgroundGradient,
              ),
              child: BlocListener<ProfileCubit, ProfileState>(
                listener: (context, state) {
                  if (state is ProfileLoaded) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const HomePage()),
                    );
                  } else if (state is ProfileError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red.shade400,
                      ),
                    );
                  }
                },
                child: SafeArea(
                  child: Column(
                    children: [
                      // Progress indicator
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: _buildProgressIndicator(),
                      ),
                      
                      // Page content
                      Expanded(
                        child: PageView(
                          controller: _pageController,
                          physics: const NeverScrollableScrollPhysics(),
                          onPageChanged: (page) {
                            setState(() => _currentPage = page);
                          },
                          children: [
                            _buildBasicInfoPage(),
                            _buildGenderPage(),
                            _buildGoalPage(),
                            _buildActivityPage(),
                          ],
                        ),
                      ),
                      
                      // Navigation buttons
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            if (_currentPage > 0)
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    _pageController.previousPage(
                                      duration: const Duration(milliseconds: 400),
                                      curve: Curves.easeOutCubic,
                                    );
                                  },
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    side: BorderSide(
                                      color: AppColors.primaryStart.withOpacity(0.5),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: const Text('Back'),
                                ),
                              ),
                            if (_currentPage > 0) const SizedBox(width: 16),
                            Expanded(
                              flex: _currentPage > 0 ? 2 : 1,
                              child: BlocBuilder<ProfileCubit, ProfileState>(
                                builder: (ctx, state) {
                                  return GradientButton(
                                    text: _currentPage < 3 ? 'Continue' : 'Get Started',
                                    icon: _currentPage < 3 
                                        ? Iconsax.arrow_right_1 
                                        : Iconsax.tick_circle,
                                    isLoading: state is ProfileLoading,
                                    onPressed: () => _nextPage(blocContext),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Row(
      children: List.generate(4, (index) {
        final isActive = index <= _currentPage;
        final isCurrent = index == _currentPage;
        
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(right: index < 3 ? 8 : 0),
            decoration: BoxDecoration(
              gradient: isActive ? AppColors.primaryGradient : null,
              color: isActive ? null : AppColors.darkCardLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildBasicInfoPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPageHeader(
            icon: Iconsax.user_edit,
            title: 'Tell us about yourself',
            subtitle: 'This helps us personalize your fitness plan',
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 32),
          
          // Weight
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Iconsax.weight, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text('Weight', style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    Text(
                      '${_weight.toStringAsFixed(1)} kg',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.accent,
                    thumbColor: AppColors.accent,
                  ),
                  child: Slider(
                    value: _weight,
                    min: 30,
                    max: 200,
                    onChanged: (value) => setState(() => _weight = value),
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideX(begin: -0.1),
          const SizedBox(height: 16),
          
          // Height
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: AppColors.warmGradient,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Iconsax.ruler, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text('Height', style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    Text(
                      '${_height.toStringAsFixed(0)} cm',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.accentOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.accentOrange,
                    thumbColor: AppColors.accentOrange,
                  ),
                  child: Slider(
                    value: _height,
                    min: 120,
                    max: 220,
                    onChanged: (value) => setState(() => _height = value),
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 300.ms, duration: 500.ms).slideX(begin: 0.1),
          const SizedBox(height: 16),
          
          // Age
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: AppColors.successGradient,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Iconsax.calendar, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text('Age', style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    Text(
                      '$_age years',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.accentGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.accentGreen,
                    thumbColor: AppColors.accentGreen,
                  ),
                  child: Slider(
                    value: _age.toDouble(),
                    min: 13,
                    max: 80,
                    onChanged: (value) => setState(() => _age = value.round()),
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 400.ms, duration: 500.ms).slideX(begin: -0.1),
        ],
      ),
    );
  }

  Widget _buildGenderPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPageHeader(
            icon: Iconsax.people,
            title: 'What is your gender?',
            subtitle: 'This helps calculate your metabolic rate accurately',
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 32),
          
          ...Gender.values.asMap().entries.map((entry) {
            final index = entry.key;
            final gender = entry.value;
            final isSelected = _gender == gender;
            final icons = [Iconsax.man, Iconsax.woman, Iconsax.user];
            final colors = [AppColors.accent, AppColors.accentPink, AppColors.accentGreen];
            
            return GlassCard(
              margin: const EdgeInsets.only(bottom: 12),
              gradient: isSelected 
                  ? LinearGradient(
                      colors: [
                        colors[index].withOpacity(0.3),
                        AppColors.darkCard,
                      ],
                    )
                  : null,
              onTap: () => setState(() => _gender = gender),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: isSelected 
                          ? LinearGradient(colors: [colors[index], colors[index].withOpacity(0.7)])
                          : null,
                      color: isSelected ? null : AppColors.darkCardLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icons[index],
                      color: isSelected ? Colors.white : AppColors.textGrey,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    gender.displayName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: isSelected ? colors[index] : AppColors.textLight,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      gradient: isSelected ? LinearGradient(colors: [colors[index], colors[index].withOpacity(0.7)]) : null,
                      border: isSelected ? null : Border.all(color: AppColors.textGrey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: isSelected 
                        ? const Icon(Icons.check, color: Colors.white, size: 16)
                        : null,
                  ),
                ],
              ),
            ).animate().fadeIn(
              delay: Duration(milliseconds: 200 + (index * 100)),
              duration: 500.ms,
            ).slideX(begin: 0.1);
          }),
        ],
      ),
    );
  }

  Widget _buildGoalPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPageHeader(
            icon: Iconsax.flag,
            title: 'What is your goal?',
            subtitle: 'We\'ll create a plan tailored to your objectives',
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 32),
          
          ...FitnessGoal.values.asMap().entries.map((entry) {
            final index = entry.key;
            final goal = entry.value;
            final isSelected = _fitnessGoal == goal;
            final icons = [Iconsax.arrow_down_2, Iconsax.weight_1, Iconsax.chart_success];
            final colors = [AppColors.accentGreen, AppColors.accentOrange, AppColors.accent];
            final descriptions = [
              'Burn fat and get lean',
              'Build strength and size',
              'Stay fit and healthy',
            ];
            
            return GlassCard(
              margin: const EdgeInsets.only(bottom: 12),
              gradient: isSelected 
                  ? LinearGradient(
                      colors: [
                        colors[index].withOpacity(0.3),
                        AppColors.darkCard,
                      ],
                    )
                  : null,
              onTap: () => setState(() => _fitnessGoal = goal),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: isSelected 
                          ? LinearGradient(colors: [colors[index], colors[index].withOpacity(0.7)])
                          : null,
                      color: isSelected ? null : AppColors.darkCardLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icons[index],
                      color: isSelected ? Colors.white : AppColors.textGrey,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goal.displayName,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: isSelected ? colors[index] : AppColors.textLight,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          descriptions[index],
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      gradient: isSelected ? LinearGradient(colors: [colors[index], colors[index].withOpacity(0.7)]) : null,
                      border: isSelected ? null : Border.all(color: AppColors.textGrey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: isSelected 
                        ? const Icon(Icons.check, color: Colors.white, size: 16)
                        : null,
                  ),
                ],
              ),
            ).animate().fadeIn(
              delay: Duration(milliseconds: 200 + (index * 100)),
              duration: 500.ms,
            ).slideX(begin: 0.1);
          }),
        ],
      ),
    );
  }

  Widget _buildActivityPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPageHeader(
            icon: Iconsax.activity,
            title: 'How active are you?',
            subtitle: 'This determines your daily calorie needs',
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 32),
          
          ...ActivityLevel.values.asMap().entries.map((entry) {
            final index = entry.key;
            final level = entry.value;
            final isSelected = _activityLevel == level;
            
            return GlassCard(
              margin: const EdgeInsets.only(bottom: 12),
              gradient: isSelected 
                  ? LinearGradient(
                      colors: [
                        AppColors.primaryStart.withOpacity(0.3),
                        AppColors.darkCard,
                      ],
                    )
                  : null,
              onTap: () => setState(() => _activityLevel = level),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.primaryGradient : null,
                      color: isSelected ? null : AppColors.darkCardLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textGrey,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      level.displayName,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isSelected ? AppColors.primaryStart : AppColors.textLight,
                      ),
                    ),
                  ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.primaryGradient : null,
                      border: isSelected ? null : Border.all(color: AppColors.textGrey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: isSelected 
                        ? const Icon(Icons.check, color: Colors.white, size: 16)
                        : null,
                  ),
                ],
              ),
            ).animate().fadeIn(
              delay: Duration(milliseconds: 200 + (index * 80)),
              duration: 500.ms,
            ).slideX(begin: 0.1);
          }),
        ],
      ),
    );
  }

  Widget _buildPageHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(icon, color: Colors.white, size: 32),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
