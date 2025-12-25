import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/data/user_data_store.dart';
import '../../../../core/entities/enums.dart';

class HealthCalculatorsPage extends StatefulWidget {
  const HealthCalculatorsPage({super.key});

  @override
  State<HealthCalculatorsPage> createState() => _HealthCalculatorsPageState();
}

class _HealthCalculatorsPageState extends State<HealthCalculatorsPage> {
  @override
  Widget build(BuildContext context) {
    final profile = UserDataStore.getCurrentUserProfile();
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader().animate().fadeIn(duration: 500.ms),
                const SizedBox(height: 24),
                _buildBMICard(profile).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                const SizedBox(height: 16),
                _buildBodyFatCard(profile).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                const SizedBox(height: 16),
                _buildIdealWeightCard(profile).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                const SizedBox(height: 16),
                _buildCalorieNeedsCard(profile).animate().fadeIn(delay: 400.ms, duration: 500.ms),
                const SizedBox(height: 16),
                _buildHealthTipsCard(profile).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                const SizedBox(height: 100),
              ],
            ),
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Health Analysis', style: Theme.of(context).textTheme.headlineMedium),
              Text('Based on your body metrics', style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: AppColors.successGradient,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Iconsax.health, color: Colors.white),
        ),
      ],
    );
  }


  Widget _buildBMICard(UserProfileData? profile) {
    final bmi = profile?.bmi ?? 24.0;
    final category = _getBMICategory(bmi);
    final color = _getBMIColor(bmi);
    final emoji = _getBMIEmoji(bmi);
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Iconsax.weight, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Body Mass Index (BMI)', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text('Weight relative to height', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              Text(emoji, style: const TextStyle(fontSize: 32)),
            ],
          ),
          const SizedBox(height: 24),
          
          // BMI Value Display
          Row(
            children: [
              CircularPercentIndicator(
                radius: 50,
                lineWidth: 10,
                percent: (bmi / 40).clamp(0.0, 1.0),
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      bmi.toStringAsFixed(1),
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    Text('BMI', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                progressColor: color,
                backgroundColor: AppColors.darkCardLight,
                circularStrokeCap: CircularStrokeCap.round,
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _getBMIDescription(bmi),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // BMI Scale
          _buildBMIScale(bmi),
        ],
      ),
    );
  }

  Widget _buildBMIScale(double bmi) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(flex: 185, child: Container(height: 8, decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.horizontal(left: Radius.circular(4))))),
            Expanded(flex: 65, child: Container(height: 8, color: AppColors.accentGreen)),
            Expanded(flex: 50, child: Container(height: 8, color: AppColors.accentOrange)),
            Expanded(flex: 100, child: Container(height: 8, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.horizontal(right: Radius.circular(4))))),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('< 18.5', style: TextStyle(color: Colors.blue, fontSize: 10)),
                Text('18.5', style: TextStyle(color: AppColors.textGrey, fontSize: 10)),
                Text('25', style: TextStyle(color: AppColors.textGrey, fontSize: 10)),
                Text('30', style: TextStyle(color: AppColors.textGrey, fontSize: 10)),
                Text('40+', style: TextStyle(color: Colors.red, fontSize: 10)),
              ],
            ),
            Positioned(
              left: ((bmi.clamp(10, 40) - 10) / 30 * MediaQuery.of(context).size.width * 0.8).clamp(0, MediaQuery.of(context).size.width * 0.8),
              top: -20,
              child: Icon(Iconsax.arrow_down5, color: AppColors.primaryStart, size: 16),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildScaleLabel('Underweight', Colors.blue),
            _buildScaleLabel('Normal', AppColors.accentGreen),
            _buildScaleLabel('Overweight', AppColors.accentOrange),
            _buildScaleLabel('Obese', Colors.red),
          ],
        ),
      ],
    );
  }

  Widget _buildScaleLabel(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: AppColors.textGrey, fontSize: 10)),
      ],
    );
  }

  Widget _buildBodyFatCard(UserProfileData? profile) {
    final bodyFat = _calculateBodyFat(profile);
    final category = _getBodyFatCategory(bodyFat, profile?.gender ?? Gender.male);
    final color = _getBodyFatColor(bodyFat, profile?.gender ?? Gender.male);
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Iconsax.chart_2, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Estimated Body Fat', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text('Based on BMI formula (estimate)', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      '${bodyFat.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(category, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBodyFatBar('Essential', profile?.gender == Gender.female ? 13 : 5, Colors.red),
                    const SizedBox(height: 8),
                    _buildBodyFatBar('Athletes', profile?.gender == Gender.female ? 20 : 13, Colors.blue),
                    const SizedBox(height: 8),
                    _buildBodyFatBar('Fitness', profile?.gender == Gender.female ? 24 : 17, AppColors.accentGreen),
                    const SizedBox(height: 8),
                    _buildBodyFatBar('Average', profile?.gender == Gender.female ? 31 : 24, AppColors.accentOrange),
                    const SizedBox(height: 8),
                    _buildBodyFatBar('Obese', profile?.gender == Gender.female ? 32 : 25, Colors.red),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBodyFatBar(String label, int percent, Color color) {
    return Row(
      children: [
        SizedBox(width: 60, child: Text(label, style: TextStyle(color: AppColors.textGrey, fontSize: 11))),
        Expanded(
          child: LinearPercentIndicator(
            padding: EdgeInsets.zero,
            lineHeight: 6,
            percent: percent / 40,
            backgroundColor: AppColors.darkCardLight,
            progressColor: color,
            barRadius: const Radius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Text('$percent%', style: TextStyle(color: AppColors.textGrey, fontSize: 11)),
      ],
    );
  }


  Widget _buildIdealWeightCard(UserProfileData? profile) {
    final height = profile?.height ?? 170;
    final currentWeight = profile?.weight ?? 70;
    final gender = profile?.gender ?? Gender.male;
    
    final idealWeightMin = _calculateIdealWeight(height, gender, 'min');
    final idealWeightMax = _calculateIdealWeight(height, gender, 'max');
    final idealWeightMid = (idealWeightMin + idealWeightMax) / 2;
    
    final difference = currentWeight - idealWeightMid;
    final isOverweight = difference > 0;
    final isUnderweight = difference < -5;
    
    Color statusColor;
    String statusText;
    IconData statusIcon;
    
    if (difference.abs() <= 5) {
      statusColor = AppColors.accentGreen;
      statusText = 'You\'re at a healthy weight! 🎉';
      statusIcon = Iconsax.tick_circle;
    } else if (isOverweight) {
      statusColor = AppColors.accentOrange;
      statusText = 'Consider losing ${difference.toStringAsFixed(1)} kg';
      statusIcon = Iconsax.arrow_down_2;
    } else {
      statusColor = Colors.blue;
      statusText = 'Consider gaining ${difference.abs().toStringAsFixed(1)} kg';
      statusIcon = Iconsax.arrow_up_2;
    }
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Iconsax.ruler, color: statusColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ideal Weight Range', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text('Based on your height (${height.toStringAsFixed(0)} cm)', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Weight comparison
          Row(
            children: [
              Expanded(
                child: _buildWeightBox('Current', currentWeight, AppColors.primaryStart),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildWeightBox('Ideal Min', idealWeightMin, AppColors.accentGreen),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildWeightBox('Ideal Max', idealWeightMax, AppColors.accentGreen),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Status message
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: statusColor.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(statusIcon, color: statusColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    statusText,
                    style: TextStyle(color: statusColor, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeightBox(String label, double weight, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Text(
            '${weight.toStringAsFixed(1)}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text('kg', style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildCalorieNeedsCard(UserProfileData? profile) {
    final bmr = profile?.bmr ?? 1700;
    final tdee = profile?.tdee ?? 2200;
    final goal = profile?.fitnessGoal ?? FitnessGoal.maintain;
    final target = profile?.dailyCalorieTarget ?? 2200;
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: AppColors.warmGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Iconsax.flash_1, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Daily Calorie Needs', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text('Personalized for your goal', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          Row(
            children: [
              Expanded(child: _buildCalorieItem('BMR', bmr, 'At rest', AppColors.accent)),
              const SizedBox(width: 12),
              Expanded(child: _buildCalorieItem('TDEE', tdee, 'With activity', AppColors.accentOrange)),
              const SizedBox(width: 12),
              Expanded(child: _buildCalorieItem('Target', target, goal.displayName, AppColors.accentGreen)),
            ],
          ),
          const SizedBox(height: 20),
          
          // Explanation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.darkCardLight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Iconsax.info_circle, color: AppColors.accent, size: 18),
                    const SizedBox(width: 8),
                    Text('How it works', style: Theme.of(context).textTheme.titleSmall),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '• BMR: Calories burned at complete rest\n'
                  '• TDEE: Total daily energy with your activity level\n'
                  '• Target: Adjusted for ${goal == FitnessGoal.loseWeight ? "weight loss (-500 cal)" : goal == FitnessGoal.gainMuscle ? "muscle gain (+300 cal)" : "maintenance"}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalorieItem(String label, int value, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            '$value',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text('kcal', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: AppColors.textGrey, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildHealthTipsCard(UserProfileData? profile) {
    final bmi = profile?.bmi ?? 24.0;
    final tips = _getHealthTips(bmi, profile?.fitnessGoal ?? FitnessGoal.maintain);
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Iconsax.lamp_on, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Text('Personalized Tips', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 20),
          ...tips.map((tip) => _buildTipItem(tip)).toList(),
        ],
      ),
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(tip, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }


  // Helper methods
  String _getBMICategory(double bmi) {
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

  String _getBMIEmoji(double bmi) {
    if (bmi < 18.5) return '🥗';
    if (bmi < 25) return '💪';
    if (bmi < 30) return '⚠️';
    return '🏥';
  }

  String _getBMIDescription(double bmi) {
    if (bmi < 18.5) {
      return 'You may need to gain some weight. Focus on nutrient-rich foods and strength training.';
    }
    if (bmi < 25) {
      return 'Great job! You\'re in the healthy weight range. Keep maintaining your lifestyle.';
    }
    if (bmi < 30) {
      return 'Consider making lifestyle changes. Focus on balanced diet and regular exercise.';
    }
    return 'It\'s recommended to consult a healthcare professional for personalized advice.';
  }

  double _calculateBodyFat(UserProfileData? profile) {
    if (profile == null) return 20.0;
    
    final bmi = profile.bmi;
    final age = profile.age;
    final isMale = profile.gender == Gender.male;
    
    // Using the BMI-based body fat formula (Deurenberg formula)
    // Body Fat % = (1.20 × BMI) + (0.23 × Age) − (10.8 × Sex) − 5.4
    // Sex: Male = 1, Female = 0
    final bodyFat = (1.20 * bmi) + (0.23 * age) - (10.8 * (isMale ? 1 : 0)) - 5.4;
    return bodyFat.clamp(5.0, 50.0);
  }

  String _getBodyFatCategory(double bodyFat, Gender gender) {
    if (gender == Gender.female) {
      if (bodyFat < 14) return 'Essential';
      if (bodyFat < 21) return 'Athletes';
      if (bodyFat < 25) return 'Fitness';
      if (bodyFat < 32) return 'Average';
      return 'Obese';
    } else {
      if (bodyFat < 6) return 'Essential';
      if (bodyFat < 14) return 'Athletes';
      if (bodyFat < 18) return 'Fitness';
      if (bodyFat < 25) return 'Average';
      return 'Obese';
    }
  }

  Color _getBodyFatColor(double bodyFat, Gender gender) {
    if (gender == Gender.female) {
      if (bodyFat < 14) return Colors.red;
      if (bodyFat < 21) return Colors.blue;
      if (bodyFat < 25) return AppColors.accentGreen;
      if (bodyFat < 32) return AppColors.accentOrange;
      return Colors.red;
    } else {
      if (bodyFat < 6) return Colors.red;
      if (bodyFat < 14) return Colors.blue;
      if (bodyFat < 18) return AppColors.accentGreen;
      if (bodyFat < 25) return AppColors.accentOrange;
      return Colors.red;
    }
  }

  double _calculateIdealWeight(double heightCm, Gender gender, String type) {
    // Using the Devine formula
    final heightInches = heightCm / 2.54;
    final inchesOver5Feet = heightInches - 60;
    
    double idealWeight;
    if (gender == Gender.male) {
      idealWeight = 50 + (2.3 * inchesOver5Feet);
    } else {
      idealWeight = 45.5 + (2.3 * inchesOver5Feet);
    }
    
    if (type == 'min') return idealWeight * 0.9;
    if (type == 'max') return idealWeight * 1.1;
    return idealWeight;
  }

  List<String> _getHealthTips(double bmi, FitnessGoal goal) {
    final tips = <String>[];
    
    if (bmi < 18.5) {
      tips.add('Increase calorie intake with nutrient-dense foods like nuts, avocados, and whole grains.');
      tips.add('Focus on strength training to build muscle mass.');
      tips.add('Eat more frequently - aim for 5-6 smaller meals per day.');
    } else if (bmi >= 25) {
      tips.add('Create a moderate calorie deficit of 500 calories per day for healthy weight loss.');
      tips.add('Increase protein intake to preserve muscle while losing fat.');
      tips.add('Combine cardio with strength training for best results.');
    } else {
      tips.add('Maintain your healthy weight with balanced nutrition.');
      tips.add('Stay active with at least 150 minutes of moderate exercise per week.');
    }
    
    // Goal-specific tips
    switch (goal) {
      case FitnessGoal.loseWeight:
        tips.add('Track your food intake to stay aware of calories consumed.');
        tips.add('Drink plenty of water - sometimes thirst is mistaken for hunger.');
        break;
      case FitnessGoal.gainMuscle:
        tips.add('Consume 1.6-2.2g of protein per kg of body weight daily.');
        tips.add('Progressive overload is key - gradually increase weights in training.');
        break;
      case FitnessGoal.maintain:
        tips.add('Focus on consistency rather than perfection.');
        tips.add('Get 7-9 hours of quality sleep for optimal recovery.');
        break;
    }
    
    tips.add('Stay hydrated - aim for at least 2-3 liters of water daily.');
    
    return tips;
  }
}
