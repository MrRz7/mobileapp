import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      title: '🔥 Time to workout!',
      message: 'Your daily workout is waiting. Let\'s crush those goals!',
      time: DateTime.now().subtract(const Duration(minutes: 5)),
      type: NotificationType.workout,
      isRead: false,
    ),
    NotificationItem(
      id: '2',
      title: '🍽️ Lunch time!',
      message: 'Don\'t forget to eat your planned meal: Grilled Chicken Salad',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      type: NotificationType.meal,
      isRead: false,
    ),
    NotificationItem(
      id: '3',
      title: '📊 Weekly Progress',
      message: 'You\'ve completed 5 workouts this week! Keep it up!',
      time: DateTime.now().subtract(const Duration(hours: 5)),
      type: NotificationType.progress,
      isRead: true,
    ),
    NotificationItem(
      id: '4',
      title: '💪 Motivation',
      message: '"The only bad workout is the one that didn\'t happen."',
      time: DateTime.now().subtract(const Duration(days: 1)),
      type: NotificationType.motivation,
      isRead: true,
    ),
    NotificationItem(
      id: '5',
      title: '🎯 Goal Achieved!',
      message: 'Congratulations! You\'ve reached your weekly workout goal!',
      time: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      type: NotificationType.achievement,
      isRead: true,
    ),
    NotificationItem(
      id: '6',
      title: '⚡ Streak Alert',
      message: 'You\'re on a 7-day streak! Don\'t break it!',
      time: DateTime.now().subtract(const Duration(days: 2)),
      type: NotificationType.streak,
      isRead: true,
    ),
    NotificationItem(
      id: '7',
      title: '🏋️ New Workout Available',
      message: 'Check out the new HIIT workout we\'ve added for you!',
      time: DateTime.now().subtract(const Duration(days: 3)),
      type: NotificationType.newContent,
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(unreadCount),
              Expanded(
                child: _notifications.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: _notifications.length,
                        itemBuilder: (context, index) {
                          return _buildNotificationCard(_notifications[index])
                              .animate()
                              .fadeIn(
                                delay: Duration(milliseconds: index * 50),
                                duration: 400.ms,
                              )
                              .slideX(begin: 0.1);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(int unreadCount) {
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Notifications',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    if (unreadCount > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '$unreadCount new',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  'Stay updated with your fitness journey',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          if (_notifications.isNotEmpty)
            PopupMenuButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Iconsax.more, color: AppColors.textLight),
              ),
              color: AppColors.darkCard,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              itemBuilder: (context) => [
                PopupMenuItem(
                  onTap: _markAllAsRead,
                  child: const Row(
                    children: [
                      Icon(Iconsax.tick_circle, color: AppColors.accentGreen),
                      SizedBox(width: 12),
                      Text('Mark all as read'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  onTap: _clearAll,
                  child: const Row(
                    children: [
                      Icon(Iconsax.trash, color: AppColors.accentPink),
                      SizedBox(width: 12),
                      Text('Clear all'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(NotificationItem notification) {
    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.accentPink.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Iconsax.trash, color: AppColors.accentPink),
      ),
      onDismissed: (direction) {
        setState(() {
          _notifications.removeWhere((n) => n.id == notification.id);
        });
      },
      child: GestureDetector(
        onTap: () => _markAsRead(notification),
        child: GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: _getGradientForType(notification.type),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  _getIconForType(notification.type),
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style:
                                Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontWeight: notification.isRead
                                          ? FontWeight.normal
                                          : FontWeight.bold,
                                    ),
                          ),
                        ),
                        if (!notification.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryStart,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: notification.isRead
                                ? AppColors.textGrey
                                : AppColors.textLight,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatTime(notification.time),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textGrey,
                            fontSize: 11,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Icon(
              Iconsax.notification,
              size: 60,
              color: AppColors.textGrey,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No notifications yet',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'We\'ll notify you when something\nimportant happens',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  LinearGradient _getGradientForType(NotificationType type) {
    switch (type) {
      case NotificationType.workout:
        return AppColors.primaryGradient;
      case NotificationType.meal:
        return AppColors.warmGradient;
      case NotificationType.progress:
        return AppColors.successGradient;
      case NotificationType.motivation:
        return AppColors.accentGradient;
      case NotificationType.achievement:
        return const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
        );
      case NotificationType.streak:
        return const LinearGradient(
          colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
        );
      case NotificationType.newContent:
        return const LinearGradient(
          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
        );
    }
  }

  IconData _getIconForType(NotificationType type) {
    switch (type) {
      case NotificationType.workout:
        return Iconsax.activity;
      case NotificationType.meal:
        return Iconsax.cake;
      case NotificationType.progress:
        return Iconsax.chart_2;
      case NotificationType.motivation:
        return Iconsax.heart;
      case NotificationType.achievement:
        return Iconsax.medal_star;
      case NotificationType.streak:
        return Iconsax.flash_1;
      case NotificationType.newContent:
        return Iconsax.add_circle;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inMinutes < 1) {
      return 'Just now';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }

  void _markAsRead(NotificationItem notification) {
    setState(() {
      final index = _notifications.indexWhere((n) => n.id == notification.id);
      if (index != -1) {
        _notifications[index] = notification.copyWith(isRead: true);
      }
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var i = 0; i < _notifications.length; i++) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    });
  }

  void _clearAll() {
    setState(() {
      _notifications.clear();
    });
  }
}

enum NotificationType {
  workout,
  meal,
  progress,
  motivation,
  achievement,
  streak,
  newContent,
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime time;
  final NotificationType type;
  final bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
  });

  NotificationItem copyWith({
    String? id,
    String? title,
    String? message,
    DateTime? time,
    NotificationType? type,
    bool? isRead,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      time: time ?? this.time,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
    );
  }
}
