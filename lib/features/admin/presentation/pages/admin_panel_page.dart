import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';

class AdminPanelPage extends StatefulWidget {
  const AdminPanelPage({super.key});

  @override
  State<AdminPanelPage> createState() => _AdminPanelPageState();
}

class _AdminPanelPageState extends State<AdminPanelPage> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: IndexedStack(
                  index: _selectedTab,
                  children: [
                    _buildDashboard(),
                    _buildUsersTab(),
                    _buildContentTab(),
                    _buildSettingsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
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
              Row(
                children: [
                  Text(
                    'Admin Panel',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'ADMIN',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Manage your fitness app',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = ['Dashboard', 'Users', 'Content', 'Settings'];
    final icons = [Iconsax.chart_2, Iconsax.people, Iconsax.document, Iconsax.setting_2];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _selectedTab == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icons[index],
                      size: 18,
                      color: isSelected ? Colors.white : AppColors.textGrey,
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 6),
                      Text(
                        tabs[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Grid
          Row(
            children: [
              Expanded(child: _buildStatCard('Total Users', '12,458', Iconsax.people, AppColors.accentGradient, '+12%')),
              const SizedBox(width: 12),
              Expanded(child: _buildStatCard('Premium', '3,892', Iconsax.crown_1, AppColors.warmGradient, '+8%')),
            ],
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildStatCard('Active Today', '2,341', Iconsax.activity, AppColors.successGradient, '+15%')),
              const SizedBox(width: 12),
              Expanded(child: _buildStatCard('Revenue', '\$45.2k', Iconsax.dollar_circle, AppColors.primaryGradient, '+22%')),
            ],
          ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
          const SizedBox(height: 24),

          // User Growth Chart
          Text('User Growth', style: Theme.of(context).textTheme.titleMedium)
              .animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 16),
          GlassCard(
            child: SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 3),
                        FlSpot(1, 4),
                        FlSpot(2, 3.5),
                        FlSpot(3, 5),
                        FlSpot(4, 4),
                        FlSpot(5, 6),
                        FlSpot(6, 7),
                      ],
                      isCurved: true,
                      gradient: AppColors.primaryGradient,
                      barWidth: 3,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryStart.withOpacity(0.3),
                            AppColors.primaryStart.withOpacity(0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ).animate().fadeIn(delay: 300.ms),
          const SizedBox(height: 24),

          // Recent Activity
          Text('Recent Activity', style: Theme.of(context).textTheme.titleMedium)
              .animate().fadeIn(delay: 400.ms),
          const SizedBox(height: 16),
          ...List.generate(5, (index) {
            final activities = [
              ('New user registered', 'john@email.com', '2 min ago', Iconsax.user_add),
              ('Premium subscription', 'sarah@email.com', '15 min ago', Iconsax.crown_1),
              ('Workout completed', 'mike@email.com', '32 min ago', Iconsax.activity),
              ('Profile updated', 'emma@email.com', '1 hour ago', Iconsax.edit),
              ('New user registered', 'alex@email.com', '2 hours ago', Iconsax.user_add),
            ];
            return _buildActivityItem(
              activities[index].$1,
              activities[index].$2,
              activities[index].$3,
              activities[index].$4,
            ).animate().fadeIn(delay: Duration(milliseconds: 500 + (index * 50)));
          }),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, LinearGradient gradient, String change) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  change,
                  style: const TextStyle(
                    color: AppColors.accentGreen,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(title, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String subtitle, String time, IconData icon) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Text(time, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildUsersTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const TextField(
              style: TextStyle(color: AppColors.textLight),
              decoration: InputDecoration(
                hintText: 'Search users...',
                hintStyle: TextStyle(color: AppColors.textGrey),
                border: InputBorder.none,
                icon: Icon(Iconsax.search_normal, color: AppColors.textGrey),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // User List
          ...List.generate(10, (index) {
            final users = [
              ('John Doe', 'john@email.com', 'Premium', true),
              ('Sarah Smith', 'sarah@email.com', 'Free', true),
              ('Mike Johnson', 'mike@email.com', 'Premium', true),
              ('Emma Wilson', 'emma@email.com', 'Free', false),
              ('Alex Brown', 'alex@email.com', 'Admin', true),
              ('Lisa Davis', 'lisa@email.com', 'Free', true),
              ('Tom Miller', 'tom@email.com', 'Premium', false),
              ('Amy Taylor', 'amy@email.com', 'Free', true),
              ('Chris Lee', 'chris@email.com', 'Premium', true),
              ('Kate White', 'kate@email.com', 'Free', true),
            ];
            return _buildUserItem(
              users[index].$1,
              users[index].$2,
              users[index].$3,
              users[index].$4,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildUserItem(String name, String email, String role, bool isActive) {
    Color roleColor;
    switch (role) {
      case 'Admin':
        roleColor = Colors.red;
        break;
      case 'Premium':
        roleColor = const Color(0xFFFFD700);
        break;
      default:
        roleColor = AppColors.textGrey;
    }

    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                name[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: roleColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        role,
                        style: TextStyle(
                          color: roleColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(email, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: isActive ? AppColors.accentGreen : AppColors.textGrey,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {},
            icon: const Icon(Iconsax.more, color: AppColors.textGrey),
          ),
        ],
      ),
    );
  }

  Widget _buildContentTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildContentSection('Workouts', '156 exercises', Iconsax.activity),
          _buildContentSection('Meals', '89 recipes', Iconsax.cake),
          _buildContentSection('Articles', '42 posts', Iconsax.document),
          _buildContentSection('Videos', '28 tutorials', Iconsax.video),
        ],
      ),
    );
  }

  Widget _buildContentSection(String title, String count, IconData icon) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 16),
      onTap: () {},
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(count, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const Icon(Iconsax.arrow_right_3, color: AppColors.textGrey),
        ],
      ),
    );
  }

  Widget _buildSettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSettingItem('App Configuration', 'General settings', Iconsax.setting_2),
          _buildSettingItem('Notifications', 'Push notification settings', Iconsax.notification),
          _buildSettingItem('Analytics', 'View detailed analytics', Iconsax.chart_1),
          _buildSettingItem('Backup', 'Database backup', Iconsax.document_download),
          _buildSettingItem('API Keys', 'Manage API integrations', Iconsax.key),
          _buildSettingItem('Logs', 'System logs', Iconsax.document_text),
        ],
      ),
    );
  }

  Widget _buildSettingItem(String title, String subtitle, IconData icon) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      onTap: () {},
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.darkCardLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryStart, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const Icon(Iconsax.arrow_right_3, color: AppColors.textGrey),
        ],
      ),
    );
  }
}
