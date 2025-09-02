import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';
import '../../models/video_model.dart';
import '../../models/user_model.dart';
import '../../widgets/video_player_widget.dart';
import '../search/search_screen.dart';
import '../live/live_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  int _currentVideoIndex = 0;
  
  // Mock data - في التطبيق الحقيقي سيأتي من AWS
  final List<VideoModel> _videos = [
    VideoModel(
      id: '1',
      userId: 'user1',
      videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
      thumbnailUrl: 'https://picsum.photos/400/600?random=1',
      title: 'فيديو رائع #1',
      description: 'هذا فيديو تجريبي رائع مع محتوى ممتع ومسلي للجميع! 🎬✨',
      hashtags: ['#رائع', '#تجريبي', '#فيديو', '#ترفيه'],
      musicTitle: 'موسيقى رائعة - فنان مشهور',
      duration: 30,
      viewsCount: 125000,
      likesCount: 12500,
      commentsCount: 890,
      sharesCount: 450,
      isLiked: false,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      user: UserModel(
        id: 'user1',
        username: 'ahmed_123',
        displayName: 'أحمد محمد',
        email: 'ahmed@example.com',
        profileImageUrl: 'https://picsum.photos/150/150?random=10',
        followersCount: 150000,
        followingCount: 1200,
        isVerified: true,
        isFollowing: false,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      effects: ['جمال', 'تنعيم'],
      location: 'الرياض، السعودية',
      isPrivate: false,
      allowComments: true,
      allowDuet: true,
      allowStitch: true,
      aspectRatio: 9/16,
      quality: 'HD',
    ),
    VideoModel(
      id: '2',
      userId: 'user2',
      videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
      thumbnailUrl: 'https://picsum.photos/400/600?random=2',
      title: 'فيديو مضحك #2',
      description: 'محتوى مضحك ومسلي يجعلك تضحك من القلب! 😂😂',
      hashtags: ['#مضحك', '#كوميدي', '#ترفيه', '#ضحك'],
      musicTitle: 'أغنية كوميدية - مطرب مشهور',
      duration: 45,
      viewsCount: 89000,
      likesCount: 8900,
      commentsCount: 670,
      sharesCount: 230,
      isLiked: true,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      user: UserModel(
        id: 'user2',
        username: 'sara_comedy',
        displayName: 'سارة الكوميدية',
        email: 'sara@example.com',
        profileImageUrl: 'https://picsum.photos/150/150?random=20',
        followersCount: 250000,
        followingCount: 800,
        isVerified: true,
        isFollowing: true,
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
      ),
      effects: ['فلتر دافئ', 'تأثير الجمال'],
      location: 'دبي، الإمارات',
      isPrivate: false,
      allowComments: true,
      allowDuet: true,
      allowStitch: true,
      aspectRatio: 9/16,
      quality: 'HD',
    ),
    VideoModel(
      id: '3',
      userId: 'user3',
      videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
      thumbnailUrl: 'https://picsum.photos/400/600?random=3',
      title: 'رقص رائع #3',
      description: 'رقصة جميلة على أنغام موسيقى رائعة! 💃🎵',
      hashtags: ['#رقص', '#موسيقى', '#فن', '#جمال'],
      musicTitle: 'أغنية رقص - DJ مشهور',
      duration: 60,
      viewsCount: 340000,
      likesCount: 34000,
      commentsCount: 1200,
      sharesCount: 890,
      isLiked: false,
      isBookmarked: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      user: UserModel(
        id: 'user3',
        username: 'dancer_pro',
        displayName: 'راقصة محترفة',
        email: 'dancer@example.com',
        profileImageUrl: 'https://picsum.photos/150/150?random=30',
        followersCount: 500000,
        followingCount: 300,
        isVerified: true,
        isFollowing: false,
        createdAt: DateTime.now().subtract(const Duration(days: 120)),
      ),
      effects: ['فلتر ملون', 'تأثير الحركة'],
      location: 'القاهرة، مصر',
      isPrivate: false,
      allowComments: true,
      allowDuet: true,
      allowStitch: true,
      aspectRatio: 9/16,
      quality: 'HD',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Video Feed
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            onPageChanged: (index) {
              setState(() {
                _currentVideoIndex = index;
              });
            },
            itemCount: _videos.length,
            itemBuilder: (context, index) {
              return VideoPlayerWidget(
                video: _videos[index],
                isActive: index == _currentVideoIndex,
              );
            },
          ),
          
          // Top Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).padding.top + AppDimensions.appBarHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Live Button
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LiveScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingM,
                            vertical: AppDimensions.paddingS,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.live_tv,
                                color: Colors.white,
                                size: AppDimensions.iconS,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'مباشر',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // App Logo
                      const Text(
                        'Bix',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      // Search Button
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SearchScreen(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.search,
                          color: AppColors.iconActive,
                          size: AppDimensions.iconL,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}