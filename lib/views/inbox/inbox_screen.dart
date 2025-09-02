import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Row(
                children: [
                  const Text(
                    'الرسائل',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      // Settings
                    },
                    icon: const Icon(
                      Icons.settings,
                      color: AppColors.iconActive,
                      size: AppDimensions.iconL,
                    ),
                  ),
                ],
              ),
            ),

            // Tab Bar
            Container(
              child: TabBar(
                controller: _tabController,
                indicatorColor: AppColors.primary,
                indicatorWeight: 3,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textSecondary,
                labelStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                ),
                tabs: const [
                  Tab(text: 'الكل'),
                  Tab(text: 'الإعجابات'),
                  Tab(text: 'التعليقات'),
                ],
              ),
            ),

            // Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildAllNotifications(),
                  _buildLikesTab(),
                  _buildCommentsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAllNotifications() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: 20,
      itemBuilder: (context, index) {
        return _buildNotificationItem(
          type: index % 3 == 0 ? 'like' : index % 3 == 1 ? 'comment' : 'follow',
          index: index,
        );
      },
    );
  }

  Widget _buildLikesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: 15,
      itemBuilder: (context, index) {
        return _buildNotificationItem(type: 'like', index: index);
      },
    );
  }

  Widget _buildCommentsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: 12,
      itemBuilder: (context, index) {
        return _buildNotificationItem(type: 'comment', index: index);
      },
    );
  }

  Widget _buildNotificationItem({required String type, required int index}) {
    IconData icon;
    Color iconColor;
    String title;
    String subtitle;

    switch (type) {
      case 'like':
        icon = Icons.favorite;
        iconColor = AppColors.error;
        title = 'أعجب مستخدم${index + 1} بفيديوك';
        subtitle = 'منذ ${index + 1} ساعة';
        break;
      case 'comment':
        icon = Icons.chat_bubble;
        iconColor = AppColors.primary;
        title = 'علق مستخدم${index + 1} على فيديوك';
        subtitle = 'تعليق رائع! أحببت هذا الفيديو كثيراً';
        break;
      case 'follow':
        icon = Icons.person_add;
        iconColor = AppColors.success;
        title = 'بدأ مستخدم${index + 1} بمتابعتك';
        subtitle = 'منذ ${index + 1} يوم';
        break;
      default:
        icon = Icons.notifications;
        iconColor = AppColors.primary;
        title = 'إشعار جديد';
        subtitle = 'تفاصيل الإشعار';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Row(
        children: [
          // User Avatar
          Stack(
            children: [
              Container(
                width: AppDimensions.avatarM,
                height: AppDimensions.avatarM,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.divider,
                    width: 1,
                  ),
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: 'https://picsum.photos/100/100?random=${index + 100}',
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.cardBackground,
                      child: const Icon(
                        Icons.person,
                        color: AppColors.iconInactive,
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.cardBackground,
                      child: const Icon(
                        Icons.person,
                        color: AppColors.iconInactive,
                      ),
                    ),
                  ),
                ),
              ),
              // Notification Icon
              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: iconColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.surface,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: AppDimensions.paddingM),

          // Notification Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Video Thumbnail (for video-related notifications)
          if (type == 'like' || type == 'comment')
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                color: AppColors.cardBackground,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                child: CachedNetworkImage(
                  imageUrl: 'https://picsum.photos/100/100?random=${index + 200}',
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      color: AppColors.iconInactive,
                      size: 24,
                    ),
                  ),
                  errorWidget: (context, url, error) => const Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      color: AppColors.iconInactive,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),

          // Follow Button (for follow notifications)
          if (type == 'follow')
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingM,
                vertical: AppDimensions.paddingS,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppDimensions.radiusL),
              ),
              child: const Text(
                'متابعة',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}