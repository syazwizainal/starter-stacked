import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:uniconfess/ui/common/app_colors.dart';
import 'package:uniconfess/ui/common/ui_helpers.dart';

import 'activity_viewmodel.dart';

class ActivityView extends StackedView<ActivityViewModel> {
  const ActivityView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    ActivityViewModel viewModel,
    Widget? child,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Activity 🔔',
                    style: TextStyle(
                      fontSize: getResponsiveLargeFontSize(context),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  verticalSpaceTiny,
                  Text(
                    'Stay in the loop with anonymous reactions.',
                    style: TextStyle(
                      fontSize: getResponsiveSmallFontSize(context),
                      color: kcLightGrey,
                    ),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.amber.withOpacity(0.2),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  color: Colors.amber,
                ),
              ),
            ],
          ),
          verticalSpaceMedium,

          // Quick Filter Tabs (e.g., All, Likes, Comments)
          Row(
            children: [
              _buildFilterBadge('All Updates', true),
              horizontalSpaceSmall,
              _buildFilterBadge('Reactions', false),
              horizontalSpaceSmall,
              _buildFilterBadge('Replies', false),
            ],
          ),
          verticalSpaceMedium,

          Text(
            'Recent Notifications',
            style: TextStyle(
              fontSize: getResponsiveMediumFontSize(context),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          verticalSpaceSmall,

          // Notification feed
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: _dummyNotifications.length,
              itemBuilder: (context, index) {
                final item = _dummyNotifications[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: item.isRead
                        ? Colors.white.withOpacity(0.02)
                        : Colors.white.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: item.isRead
                          ? Colors.white.withOpacity(0.05)
                          : item.color.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: item.color.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.icon,
                          color: item.color,
                          size: 20,
                        ),
                      ),
                      horizontalSpaceMedium,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                  height: 1.3,
                                ),
                                children: [
                                  TextSpan(
                                    text: item.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const TextSpan(text: ' '),
                                  TextSpan(text: item.description),
                                ],
                              ),
                            ),
                            verticalSpaceTiny,
                            Text(
                              item.timeAgo,
                              style: const TextStyle(
                                color: kcLightGrey,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!item.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: item.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBadge(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? kcPrimaryColor : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? kcPrimaryColor : Colors.white.withOpacity(0.1),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : kcLightGrey,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  ActivityViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      ActivityViewModel();

  @override
  void onViewModelReady(ActivityViewModel viewModel) {
    initialiseSpecialViewModelsOnce;
    super.onViewModelReady(viewModel);
  }
}

class NotificationItem {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final String timeAgo;
  final bool isRead;

  NotificationItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.isRead,
  });
}

final List<NotificationItem> _dummyNotifications = [
  NotificationItem(
    icon: Icons.favorite_rounded,
    color: Colors.pinkAccent,
    title: 'Someone',
    description: 'liked your confession in #DormSecrets',
    timeAgo: '5m ago',
    isRead: false,
  ),
  NotificationItem(
    icon: Icons.chat_bubble_rounded,
    color: Colors.purpleAccent,
    title: 'Anonymous User',
    description: 'replied: "Omg yes! That lab was impossible 😭" in #CSDept',
    timeAgo: '42m ago',
    isRead: false,
  ),
  NotificationItem(
    icon: Icons.auto_awesome_rounded,
    color: Colors.amber,
    title: 'Your confession',
    description: 'is trending in #Love with 50+ likes!',
    timeAgo: '2h ago',
    isRead: true,
  ),
  NotificationItem(
    icon: Icons.report_problem_rounded,
    color: Colors.redAccent,
    title: 'System Update:',
    description: 'Please read the updated university guidelines on community posting.',
    timeAgo: '1d ago',
    isRead: true,
  ),
];
