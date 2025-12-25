import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/entities/user_role.dart';
import '../../../../core/data/user_data_store.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/pages/sign_in_page.dart';
import '../../../subscription/presentation/pages/premium_page.dart';
import '../../../admin/presentation/pages/admin_panel_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../../../notifications/presentation/pages/notifications_page.dart';
import '../../../health/presentation/pages/health_calculators_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    UserDataStore.addListener(_onDataChanged);
  }
  
  @override
  void dispose() {
    UserDataStore.removeListener(_onDataChanged);
    super.dispose();
  }
  
  void _onDataChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final user = authState is Authenticated ? authState.user : null;
        final userRole = user?.role ?? UserRole.free;
        
        // Get real user data from store
        final profile = UserDataStore.getCurrentUserProfile();
        final progress = UserDataStore.getCurrentUserProgress();
        
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: context.backgroundGradient,
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildHeader(context).animate().fadeIn(duration: 500.ms),
                    const SizedBox(height: 24),
                    // Ad Banner for free users
                    if (userRole == UserRole.free)
                      _buildAdBanner(context)
                          .animate()
                          .fadeIn(delay: 150.ms, duration: 500.ms),
                    if (userRole == UserRole.free) const SizedBox(height: 16),
                    _buildProfileCard(context, profile, userRole)
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 500.ms)
                        .slideY(begin: 0.2),
                    const SizedBox(height: 24),
                    _buildStatsRow(context, profile, progress)
                        .animate()
                        .fadeIn(delay: 300.ms, duration: 500.ms),
                    const SizedBox(height: 24),
                    _buildHealthMetrics(context, profile)
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 500.ms),
                    const SizedBox(height: 24),
                    _buildMenuItems(context, userRole)
                        .animate()
                        .fadeIn(delay: 500.ms, duration: 500.ms),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildAdBanner(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PremiumPage()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2A2A4A), Color(0xFF1A1A2E)],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Iconsax.crown_1, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upgrade to Premium',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: const Color(0xFFFFD700),
                    ),
                  ),
                  Text(
                    'Remove ads & unlock all features',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const Icon(Iconsax.arrow_right_3, color: Color(0xFFFFD700), size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Profile',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Track your fitness journey',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Iconsax.setting_2, color: AppColors.textLight),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard(BuildContext context, UserProfileData? profile, UserRole role) {
    final name = profile?.displayName ?? 'Fitness User';
    final email = profile?.email ?? 'user@fitness.com';
    final photoUrl = profile?.photoUrl;
    
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: photoUrl == null 
                  ? (role == UserRole.admin 
                      ? const LinearGradient(colors: [Colors.red, Color(0xFFFF6B6B)])
                      : role == UserRole.premium
                          ? const LinearGradient(colors: [Color(0xFFFFD700), Color(0xFFFFA500)])
                          : AppColors.primaryGradient)
                  : null,
              borderRadius: BorderRadius.circular(20),
            ),
            child: photoUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: CachedNetworkImage(
                      imageUrl: photoUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      errorWidget: (context, url, error) => Icon(
                        role == UserRole.admin ? Iconsax.shield_tick : Iconsax.user,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                  )
                : Icon(
                    role == UserRole.admin ? Iconsax.shield_tick : Iconsax.user,
                    size: 40,
                    color: Colors.white,
                  ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: role == UserRole.admin
                        ? const LinearGradient(colors: [Colors.red, Color(0xFFFF6B6B)])
                        : role == UserRole.premium
                            ? const LinearGradient(colors: [Color(0xFFFFD700), Color(0xFFFFA500)])
                            : AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        role == UserRole.admin 
                            ? Iconsax.shield_tick 
                            : role == UserRole.premium 
                                ? Iconsax.crown_1 
                                : Iconsax.user,
                        size: 14, 
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        role.displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
            icon: const Icon(Iconsax.edit, color: AppColors.primaryStart),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context, UserProfileData? profile, UserProgressData? progress) {
    final workouts = profile?.workoutsCompleted ?? 0;
    final calories = profile?.totalCaloriesBurned ?? 0;
    final streak = profile?.currentStreak ?? 0;
    
    String formatCalories(int cal) {
      if (cal >= 1000) {
        return '${(cal / 1000).toStringAsFixed(1)}k';
      }
      return cal.toString();
    }
    
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            workouts.toString(),
            'Workouts',
            Iconsax.activity,
            AppColors.accentGradient,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            context,
            formatCalories(calories),
            'Calories',
            Iconsax.flash_1,
            AppColors.warmGradient,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            context,
            streak.toString(),
            'Streak',
            Iconsax.cup,
            AppColors.successGradient,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String value,
    String label,
    IconData icon,
    LinearGradient gradient,
  ) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildHealthMetrics(BuildContext context, UserProfileData? profile) {
    final bmi = profile?.bmi ?? 24.2;
    final bmr = profile?.bmr ?? 1700;
    final tdee = profile?.tdee ?? 2200;
    final dailyTarget = profile?.dailyCalorieTarget ?? 2200;
    final goal = profile?.goalDisplayName ?? 'Maintain';
    final activity = profile?.activityLevel.displayName.split(' ').first ?? 'Moderate';
    
    // Calculate progress percentages (normalized to 0-1 range)
    final bmiPercent = (bmi / 30).clamp(0.0, 1.0);
    final bmrPercent = (bmr / 2500).clamp(0.0, 1.0);
    final tdeePercent = (tdee / 3500).clamp(0.0, 1.0);
    
    // BMI Status
    final bmiStatus = _getBMIStatus(bmi);
    final bmiColor = _getBMIColor(bmi);
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Health Metrics',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HealthCalculatorsPage()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Iconsax.chart_2, size: 14, color: Colors.white),
                      SizedBox(width: 4),
                      Text(
                        'Full Analysis',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // BMI Status Banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: bmiColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: bmiColor.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: bmiColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    bmi < 18.5 ? Iconsax.arrow_up_2 : bmi < 25 ? Iconsax.tick_circle : Iconsax.arrow_down_2,
                    color: bmiColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BMI: ${bmi.toStringAsFixed(1)} - $bmiStatus',
                        style: TextStyle(
                          color: bmiColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _getBMIAdvice(bmi),
                        style: TextStyle(
                          color: bmiColor.withOpacity(0.8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMetricCircle(context, 'BMI', bmi.toStringAsFixed(1), bmiPercent, bmiColor),
              _buildMetricCircle(context, 'BMR', _formatNumber(bmr), bmrPercent, AppColors.accent),
              _buildMetricCircle(context, 'TDEE', _formatNumber(tdee), tdeePercent, AppColors.accentOrange),
            ],
          ),
          const SizedBox(height: 24),
          _buildMetricRow('Daily Calorie Target', '$dailyTarget kcal', Iconsax.flash_1),
          const SizedBox(height: 12),
          _buildMetricRow('Weight Goal', goal, Iconsax.weight),
          const SizedBox(height: 12),
          _buildMetricRow('Activity Level', activity, Iconsax.activity),
        ],
      ),
    );
  }
  
  String _getBMIStatus(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }
  
  Color _getBMIColor(double bmi) {
    if (bmi < 18.5) return Colors.blue;
    if (bmi < 25) return AppColors.accentGreen;
    if (bmi < 30) return AppColors.accentOrange;
    return Colors.red;
  }
  
  String _getBMIAdvice(double bmi) {
    if (bmi < 18.5) return 'Consider gaining weight for better health';
    if (bmi < 25) return 'Great! You\'re at a healthy weight';
    if (bmi < 30) return 'Consider losing some weight';
    return 'Consult a healthcare professional';
  }
  
  String _formatNumber(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(0)},${(number % 1000).toString().padLeft(3, '0').substring(0, 3)}';
    }
    return number.toString();
  }

  Widget _buildMetricCircle(
    BuildContext context,
    String label,
    String value,
    double percent,
    Color color,
  ) {
    return Column(
      children: [
        CircularPercentIndicator(
          radius: 40,
          lineWidth: 6,
          percent: percent,
          center: Text(
            value,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          progressColor: color,
          backgroundColor: AppColors.darkCardLight,
          circularStrokeCap: CircularStrokeCap.round,
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildMetricRow(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.darkCardLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryStart, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(color: AppColors.textGrey),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textLight,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context, UserRole role) {
    return Column(
      children: [
        // Admin Panel - only for admins
        if (role == UserRole.admin)
          _buildMenuItem(
            context,
            Iconsax.shield_tick,
            'Admin Panel',
            'Manage app & users',
            Colors.red,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdminPanelPage()),
              );
            },
          ),
        // Premium - only for free users
        if (role == UserRole.free)
          _buildMenuItem(
            context,
            Iconsax.crown_1,
            'Go Premium',
            'Unlock all features',
            const Color(0xFFFFD700),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PremiumPage()),
              );
            },
          ),
        _buildMenuItem(
          context,
          Iconsax.notification,
          'Notifications',
          'Manage your alerts',
          AppColors.accent,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotificationsPage()),
            );
          },
        ),
        _buildMenuItem(
          context,
          Iconsax.setting_2,
          'Settings',
          'Customize your experience',
          AppColors.accentGreen,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            );
          },
        ),
        _buildMenuItem(
          context,
          Iconsax.message_question,
          'Help & Support',
          'Get assistance',
          AppColors.accentOrange,
        ),
        _buildMenuItem(
          context,
          Iconsax.logout,
          'Sign Out',
          'See you soon!',
          AppColors.accentPink,
          onTap: () {
            context.read<AuthBloc>().add(const SignOutRequested());
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const SignInPage()),
              (route) => false,
            );
          },
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Color color, {
    VoidCallback? onTap,
  }) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const Icon(
            Iconsax.arrow_right_3,
            color: AppColors.textGrey,
            size: 20,
          ),
        ],
      ),
    );
  }
}
