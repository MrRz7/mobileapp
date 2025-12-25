import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/entities/enums.dart';
import '../../../../core/data/user_data_store.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // User profile data
  String _name = 'Fitness User';
  String? _photoUrl;
  double _weight = 75.0;
  double _height = 175.0;
  int _age = 25;
  Gender _gender = Gender.male;
  FitnessGoal _fitnessGoal = FitnessGoal.loseWeight;
  ActivityLevel _activityLevel = ActivityLevel.moderate;
  
  // Notification settings
  bool _workoutReminders = true;
  bool _mealReminders = true;
  bool _progressUpdates = true;
  bool _motivationalQuotes = true;
  TimeOfDay _workoutReminderTime = const TimeOfDay(hour: 7, minute: 0);
  
  // App settings
  String _weightUnit = 'kg';
  String _heightUnit = 'cm';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final profile = UserDataStore.getCurrentUserProfile();
    if (profile != null) {
      setState(() {
        _name = profile.displayName;
        _photoUrl = profile.photoUrl;
        _weight = profile.weight;
        _height = profile.height;
        _age = profile.age;
        _gender = profile.gender;
        _fitnessGoal = profile.fitnessGoal;
        _activityLevel = profile.activityLevel;
      });
    }
  }

  void _saveUserData() {
    final currentProfile = UserDataStore.getCurrentUserProfile();
    if (currentProfile != null) {
      // Calculate new BMI
      final heightInMeters = _height / 100;
      final newBmi = _weight / (heightInMeters * heightInMeters);
      
      // Calculate new BMR (Mifflin-St Jeor)
      int newBmr;
      if (_gender == Gender.male) {
        newBmr = (10 * _weight + 6.25 * _height - 5 * _age + 5).round();
      } else {
        newBmr = (10 * _weight + 6.25 * _height - 5 * _age - 161).round();
      }
      
      // Calculate TDEE based on activity level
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
      final newTdee = (newBmr * activityMultiplier).round();
      
      // Calculate daily calorie target based on goal
      int newCalorieTarget;
      switch (_fitnessGoal) {
        case FitnessGoal.loseWeight:
          newCalorieTarget = newTdee - 500;
          break;
        case FitnessGoal.gainMuscle:
          newCalorieTarget = newTdee + 300;
          break;
        case FitnessGoal.maintain:
          newCalorieTarget = newTdee;
          break;
      }
      
      // Update weight history
      final weightHistory = List<double>.from(currentProfile.weightHistory);
      if (weightHistory.isEmpty || weightHistory.last != _weight) {
        weightHistory.add(_weight);
        if (weightHistory.length > 5) {
          weightHistory.removeAt(0);
        }
      }
      
      final updatedProfile = currentProfile.copyWith(
        displayName: _name,
        photoUrl: _photoUrl,
        weight: _weight,
        height: _height,
        age: _age,
        gender: _gender,
        fitnessGoal: _fitnessGoal,
        activityLevel: _activityLevel,
        bmi: newBmi,
        bmr: newBmr,
        tdee: newTdee,
        dailyCalorieTarget: newCalorieTarget,
        weightHistory: weightHistory,
      );
      
      UserDataStore.updateUserProfile(currentProfile.email, updatedProfile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader().animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 24),
                      _buildProfileSection()
                          .animate()
                          .fadeIn(delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: 24),
                      _buildBodyMetrics()
                          .animate()
                          .fadeIn(delay: 200.ms, duration: 500.ms),
                      const SizedBox(height: 24),
                      _buildFitnessGoals()
                          .animate()
                          .fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 24),
                      _buildNotificationSettings()
                          .animate()
                          .fadeIn(delay: 400.ms, duration: 500.ms),
                      const SizedBox(height: 24),
                      _buildAppSettings()
                          .animate()
                          .fadeIn(delay: 500.ms, duration: 500.ms),
                      const SizedBox(height: 24),
                      _buildSaveButton()
                          .animate()
                          .fadeIn(delay: 600.ms, duration: 500.ms),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Iconsax.arrow_left, color: AppColors.textLight),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings', style: Theme.of(context).textTheme.headlineMedium),
            Text(
              'Customize your experience',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileSection() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.user_edit, color: AppColors.primaryStart),
              const SizedBox(width: 12),
              Text('Profile', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 20),
          // Profile Photo
          Center(
            child: GestureDetector(
              onTap: _pickImage,
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(30),
                      image: _photoUrl != null
                          ? DecorationImage(
                              image: NetworkImage(_photoUrl!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: _photoUrl == null
                        ? const Icon(Iconsax.user, size: 50, color: Colors.white)
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Iconsax.camera,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Name Field
          _buildTextField(
            label: 'Display Name',
            value: _name,
            icon: Iconsax.user,
            onChanged: (value) => setState(() => _name = value),
          ),
        ],
      ),
    );
  }

  Widget _buildBodyMetrics() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.health, color: AppColors.accentGreen),
              const SizedBox(width: 12),
              Text(
                'Body Metrics',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Weight
          _buildSliderField(
            label: 'Weight',
            value: _weight,
            min: 30,
            max: 200,
            unit: _weightUnit,
            icon: Iconsax.weight,
            color: AppColors.accentOrange,
            onChanged: (value) => setState(() => _weight = value),
          ),
          const SizedBox(height: 16),
          // Height
          _buildSliderField(
            label: 'Height',
            value: _height,
            min: 100,
            max: 250,
            unit: _heightUnit,
            icon: Iconsax.ruler,
            color: AppColors.accent,
            onChanged: (value) => setState(() => _height = value),
          ),
          const SizedBox(height: 16),
          // Age
          _buildSliderField(
            label: 'Age',
            value: _age.toDouble(),
            min: 13,
            max: 100,
            unit: 'years',
            icon: Iconsax.cake,
            color: AppColors.accentPink,
            onChanged: (value) => setState(() => _age = value.toInt()),
          ),
          const SizedBox(height: 16),
          // Gender
          _buildGenderSelector(),
        ],
      ),
    );
  }

  Widget _buildFitnessGoals() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.flag, color: AppColors.accentOrange),
              const SizedBox(width: 12),
              Text(
                'Fitness Goals',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Goal Selection
          _buildGoalSelector(),
          const SizedBox(height: 20),
          // Activity Level
          Text(
            'Activity Level',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 12),
          _buildActivityLevelSelector(),
        ],
      ),
    );
  }

  Widget _buildGoalSelector() {
    final goals = [
      (FitnessGoal.loseWeight, 'Lose Weight', Iconsax.arrow_down_2, '🔥'),
      (FitnessGoal.maintain, 'Stay Healthy', Iconsax.heart, '💪'),
      (FitnessGoal.gainMuscle, 'Build Muscle', Iconsax.weight, '🏋️'),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: goals.map((goal) {
        final isSelected = _fitnessGoal == goal.$1;
        return GestureDetector(
          onTap: () => setState(() => _fitnessGoal = goal.$1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: isSelected ? AppColors.primaryGradient : null,
              color: isSelected ? null : AppColors.darkCardLight,
              borderRadius: BorderRadius.circular(16),
              border: isSelected
                  ? null
                  : Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(goal.$4, style: const TextStyle(fontSize: 18)),
                const SizedBox(width: 8),
                Text(
                  goal.$2,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textLight,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActivityLevelSelector() {
    final levels = [
      (ActivityLevel.sedentary, 'Sedentary', 'Little or no exercise'),
      (ActivityLevel.light, 'Light', '1-3 days/week'),
      (ActivityLevel.moderate, 'Moderate', '3-5 days/week'),
      (ActivityLevel.active, 'Active', '6-7 days/week'),
      (ActivityLevel.veryActive, 'Very Active', 'Intense daily'),
    ];

    return Column(
      children: levels.map((level) {
        final isSelected = _activityLevel == level.$1;
        return GestureDetector(
          onTap: () => setState(() => _activityLevel = level.$1),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: isSelected ? AppColors.primaryGradient : null,
              color: isSelected ? null : AppColors.darkCardLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.white : AppColors.textGrey,
                      width: 2,
                    ),
                    color: isSelected ? Colors.white : Colors.transparent,
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, size: 14, color: AppColors.primaryStart)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        level.$2,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        level.$3,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white.withOpacity(0.8)
                              : AppColors.textGrey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildNotificationSettings() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.notification, color: AppColors.accent),
              const SizedBox(width: 12),
              Text(
                'Notifications',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSwitchTile(
            'Workout Reminders',
            'Get reminded to exercise',
            Iconsax.activity,
            _workoutReminders,
            (value) => setState(() => _workoutReminders = value),
          ),
          if (_workoutReminders) _buildTimeSelector(),
          _buildSwitchTile(
            'Meal Reminders',
            'Never miss a meal',
            Iconsax.cake,
            _mealReminders,
            (value) => setState(() => _mealReminders = value),
          ),
          _buildSwitchTile(
            'Progress Updates',
            'Weekly progress reports',
            Iconsax.chart_2,
            _progressUpdates,
            (value) => setState(() => _progressUpdates = value),
          ),
          _buildSwitchTile(
            'Motivational Quotes',
            'Daily inspiration',
            Iconsax.heart,
            _motivationalQuotes,
            (value) => setState(() => _motivationalQuotes = value),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSelector() {
    return GestureDetector(
      onTap: () async {
        final time = await showTimePicker(
          context: context,
          initialTime: _workoutReminderTime,
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.dark(
                  primary: AppColors.primaryStart,
                  surface: AppColors.darkCard,
                ),
              ),
              child: child!,
            );
          },
        );
        if (time != null) {
          setState(() => _workoutReminderTime = time);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(left: 40, bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.darkCardLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Iconsax.clock, color: AppColors.primaryStart, size: 20),
            const SizedBox(width: 12),
            Text(
              'Reminder Time: ${_workoutReminderTime.format(context)}',
              style: const TextStyle(color: AppColors.textLight),
            ),
            const Spacer(),
            const Icon(Iconsax.arrow_right_3, color: AppColors.textGrey, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildAppSettings() {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.setting_2, color: AppColors.accentPink),
              const SizedBox(width: 12),
              Text(
                'App Settings',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSwitchTile(
            'Dark Mode',
            'Use dark theme',
            Iconsax.moon,
            isDark,
            (value) {
              themeProvider.setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
            },
          ),
          const SizedBox(height: 12),
          // Unit Selection
          Row(
            children: [
              Expanded(
                child: _buildUnitSelector(
                  'Weight Unit',
                  _weightUnit,
                  ['kg', 'lbs'],
                  (value) => setState(() => _weightUnit = value),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildUnitSelector(
                  'Height Unit',
                  _heightUnit,
                  ['cm', 'ft'],
                  (value) => setState(() => _heightUnit = value),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUnitSelector(
    String label,
    String value,
    List<String> options,
    Function(String) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.darkCardLight,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: options.map((option) {
              final isSelected = value == option;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onChanged(option),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.primaryGradient : null,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      option,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.textGrey,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return GradientButton(
      text: 'Save Changes',
      icon: Iconsax.tick_circle,
      onPressed: () {
        // Save to UserDataStore
        _saveUserData();
        
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Iconsax.tick_circle, color: Colors.white),
                const SizedBox(width: 12),
                const Text('Settings saved successfully!'),
              ],
            ),
            backgroundColor: AppColors.accentGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        Navigator.pop(context);
      },
    );
  }

  Widget _buildTextField({
    required String label,
    required String value,
    required IconData icon,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.darkCardLight,
            borderRadius: BorderRadius.circular(14),
          ),
          child: TextField(
            controller: TextEditingController(text: value),
            style: const TextStyle(color: AppColors.textLight),
            decoration: InputDecoration(
              border: InputBorder.none,
              icon: Icon(icon, color: AppColors.primaryStart),
              hintText: label,
              hintStyle: const TextStyle(color: AppColors.textGrey),
            ),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildSliderField({
    required String label,
    required double value,
    required double min,
    required double max,
    required String unit,
    required IconData icon,
    required Color color,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(label, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${value.toStringAsFixed(unit == 'years' ? 0 : 1)} $unit',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            inactiveTrackColor: AppColors.darkCardLight,
            thumbColor: color,
            overlayColor: color.withOpacity(0.2),
            trackHeight: 6,
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildGenderSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Gender', style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildGenderOption(Gender.male, 'Male', '👨'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildGenderOption(Gender.female, 'Female', '👩'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderOption(Gender gender, String label, String emoji) {
    final isSelected = _gender == gender;
    return GestureDetector(
      onTap: () => setState(() => _gender = gender),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          color: isSelected ? null : AppColors.darkCardLight,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textLight,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.darkCardLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryStart, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primaryStart,
            activeTrackColor: AppColors.primaryStart.withOpacity(0.3),
            inactiveThumbColor: AppColors.textGrey,
            inactiveTrackColor: AppColors.darkCardLight,
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textGrey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Choose Photo',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildPhotoOption(
                    'Camera',
                    Iconsax.camera,
                    () {
                      Navigator.pop(context);
                      // Would use ImagePicker.pickImage(source: ImageSource.camera)
                      _showPhotoSelectedMessage();
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildPhotoOption(
                    'Gallery',
                    Iconsax.gallery,
                    () {
                      Navigator.pop(context);
                      // Would use ImagePicker.pickImage(source: ImageSource.gallery)
                      _showPhotoSelectedMessage();
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_photoUrl != null)
              TextButton(
                onPressed: () {
                  setState(() => _photoUrl = null);
                  Navigator.pop(context);
                },
                child: const Text(
                  'Remove Photo',
                  style: TextStyle(color: AppColors.accentPink),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoOption(String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: AppColors.darkCardLight,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primaryStart, size: 32),
            const SizedBox(height: 8),
            Text(label, style: Theme.of(context).textTheme.titleSmall),
          ],
        ),
      ),
    );
  }

  void _showPhotoSelectedMessage() {
    // Simulate photo selection with a placeholder
    setState(() {
      _photoUrl = 'https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=200';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Iconsax.tick_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Photo updated!'),
          ],
        ),
        backgroundColor: AppColors.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
