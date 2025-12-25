/// User roles and subscription types
enum UserRole {
  free,
  premium,
  admin;

  String get displayName {
    switch (this) {
      case UserRole.free:
        return 'Free User';
      case UserRole.premium:
        return 'Premium';
      case UserRole.admin:
        return 'Admin';
    }
  }

  bool get canAccessAllWorkouts => this == premium || this == admin;
  bool get canAccessAllMeals => this == premium || this == admin;
  bool get hasAds => this == free;
  bool get canExportData => this == premium || this == admin;
  bool get canAccessAdminPanel => this == admin;
  bool get hasUnlimitedPlans => this == premium || this == admin;
}

class UserSubscription {
  final UserRole role;
  final DateTime? premiumExpiresAt;
  final bool isTrialActive;
  final int trialDaysRemaining;

  const UserSubscription({
    required this.role,
    this.premiumExpiresAt,
    this.isTrialActive = false,
    this.trialDaysRemaining = 0,
  });

  bool get isPremiumActive {
    if (role == UserRole.admin) return true;
    if (role != UserRole.premium) return false;
    if (premiumExpiresAt == null) return false;
    return DateTime.now().isBefore(premiumExpiresAt!);
  }

  factory UserSubscription.free() {
    return const UserSubscription(role: UserRole.free);
  }

  factory UserSubscription.premium({required DateTime expiresAt}) {
    return UserSubscription(
      role: UserRole.premium,
      premiumExpiresAt: expiresAt,
    );
  }

  factory UserSubscription.admin() {
    return const UserSubscription(role: UserRole.admin);
  }

  factory UserSubscription.trial({required int daysRemaining}) {
    return UserSubscription(
      role: UserRole.premium,
      isTrialActive: true,
      trialDaysRemaining: daysRemaining,
      premiumExpiresAt: DateTime.now().add(Duration(days: daysRemaining)),
    );
  }
}

/// Premium features list
class PremiumFeatures {
  static const List<PremiumFeature> features = [
    PremiumFeature(
      icon: '🏋️',
      title: 'Unlimited Workout Plans',
      description: 'Access all workout programs and create custom plans',
    ),
    PremiumFeature(
      icon: '🍽️',
      title: 'Full Meal Library',
      description: 'Unlock 500+ recipes with detailed nutrition info',
    ),
    PremiumFeature(
      icon: '📊',
      title: 'Advanced Analytics',
      description: 'Detailed progress tracking and insights',
    ),
    PremiumFeature(
      icon: '🎯',
      title: 'Personalized Coaching',
      description: 'AI-powered recommendations based on your progress',
    ),
    PremiumFeature(
      icon: '📱',
      title: 'Ad-Free Experience',
      description: 'No interruptions during your workouts',
    ),
    PremiumFeature(
      icon: '💾',
      title: 'Data Export',
      description: 'Export your progress data anytime',
    ),
  ];
}

class PremiumFeature {
  final String icon;
  final String title;
  final String description;

  const PremiumFeature({
    required this.icon,
    required this.title,
    required this.description,
  });
}
