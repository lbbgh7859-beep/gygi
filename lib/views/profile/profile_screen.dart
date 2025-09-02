import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with TickerProviderStateMixin {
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
                    'الملف الشخصي',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      _showSettingsMenu();
                    },
                    icon: const Icon(
                      Icons.menu,
                      color: AppColors.iconActive,
                      size: AppDimensions.iconL,
                    ),
                  ),
                ],
              ),
            ),

            // Profile Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
              child: Column(
                children: [
                  // Avatar and Stats
                  Row(
                    children: [
                      // Profile Picture
                      Stack(
                        children: [
                          Container(
                            width: AppDimensions.avatarXL,
                            height: AppDimensions.avatarXL,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primary,
                                width: 3,
                              ),
                            ),
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: 'https://picsum.photos/200/200?random=1',
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: AppColors.surface,
                                  child: const Icon(
                                    Icons.person,
                                    color: AppColors.iconInactive,
                                    size: 48,
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: AppColors.surface,
                                  child: const Icon(
                                    Icons.person,
                                    color: AppColors.iconInactive,
                                    size: 48,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Verified Badge
                          const Positioned(
                            bottom: 0,
                            right: 0,
                            child: Icon(
                              Icons.verified,
                              color: AppColors.primary,
                              size: 24,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(width: AppDimensions.paddingL),

                      // Stats
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatItem('المتابعون', '125K'),
                            _buildStatItem('المتابعة', '1.2K'),
                            _buildStatItem('الإعجابات', '2.5M'),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppDimensions.paddingM),

                  // Username and Bio
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            '@my_username',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                            ),
                            child: const Text(
                              'المستوى 15',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.paddingS),
                      const Text(
                        'مرحباً بكم في ملفي الشخصي! أحب إنشاء محتوى ممتع ومسلي 🎬✨',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppDimensions.paddingM),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: AppDimensions.buttonHeightM,
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                          ),
                          child: const Center(
                            child: Text(
                              'تعديل الملف الشخصي',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.paddingM),
                      Container(
                        width: AppDimensions.buttonHeightM,
                        height: AppDimensions.buttonHeightM,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                        ),
                        child: const Icon(
                          Icons.share,
                          color: AppColors.iconActive,
                          size: AppDimensions.iconM,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppDimensions.paddingM),

                  // Coins and Rewards
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.monetization_on,
                          color: AppColors.accent,
                          size: AppDimensions.iconL,
                        ),
                        const SizedBox(width: AppDimensions.paddingS),
                        const Text(
                          'العملات: 1,250',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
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
                            'استبدال',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.paddingL),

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
                  Tab(icon: Icon(Icons.grid_on), text: 'الفيديوهات'),
                  Tab(icon: Icon(Icons.favorite), text: 'المفضلة'),
                  Tab(icon: Icon(Icons.lock), text: 'خاص'),
                ],
              ),
            ),

            // Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildVideosGrid(),
                  _buildFavoritesGrid(),
                  _buildPrivateGrid(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildVideosGrid() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingS),
      child: MasonryGridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: AppDimensions.paddingS,
        crossAxisSpacing: AppDimensions.paddingS,
        itemCount: 30,
        itemBuilder: (context, index) {
          return _buildVideoThumbnail(index);
        },
      ),
    );
  }

  Widget _buildFavoritesGrid() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingS),
      child: MasonryGridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: AppDimensions.paddingS,
        crossAxisSpacing: AppDimensions.paddingS,
        itemCount: 15,
        itemBuilder: (context, index) {
          return _buildVideoThumbnail(index + 100);
        },
      ),
    );
  }

  Widget _buildPrivateGrid() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lock,
            color: AppColors.iconInactive,
            size: 64,
          ),
          SizedBox(height: AppDimensions.paddingM),
          Text(
            'الفيديوهات الخاصة',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoThumbnail(int index) {
    final heights = [120.0, 150.0, 100.0, 130.0, 110.0];
    final height = heights[index % heights.length];
    
    return GestureDetector(
      onTap: () {
        // Navigate to video player
      },
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          color: AppColors.surface,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          child: Stack(
            children: [
              // Thumbnail
              CachedNetworkImage(
                imageUrl: 'https://picsum.photos/200/300?random=$index',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.surface,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.surface,
                  child: const Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      color: AppColors.iconInactive,
                      size: 32,
                    ),
                  ),
                ),
              ),

              // Play Button
              const Positioned(
                bottom: AppDimensions.paddingS,
                right: AppDimensions.paddingS,
                child: Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: AppDimensions.iconM,
                ),
              ),

              // Views Count
              Positioned(
                bottom: AppDimensions.paddingS,
                left: AppDimensions.paddingS,
                child: Text(
                  '${(index + 1) * 1234}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSettingsMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusL),
        ),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppDimensions.paddingL),
            _buildMenuItem(Icons.settings, 'الإعدادات'),
            _buildMenuItem(Icons.privacy_tip, 'الخصوصية'),
            _buildMenuItem(Icons.help, 'المساعدة'),
            _buildMenuItem(Icons.info, 'حول التطبيق'),
            _buildMenuItem(Icons.logout, 'تسجيل الخروج', isDestructive: true),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, {bool isDestructive = false}) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? AppColors.error : AppColors.iconActive,
        size: AppDimensions.iconM,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? AppColors.error : AppColors.textPrimary,
          fontSize: 16,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        // Handle menu item tap
      },
    );
  }
}