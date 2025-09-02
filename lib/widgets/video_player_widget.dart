import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../models/video_model.dart';

class VideoPlayerWidget extends StatefulWidget {
  final VideoModel video;
  final bool isActive;

  const VideoPlayerWidget({
    super.key,
    required this.video,
    required this.isActive,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _isLiked = false;
  bool _isBookmarked = false;
  bool _isFollowing = false;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.video.isLiked;
    _isBookmarked = widget.video.isBookmarked;
    _isFollowing = widget.video.user.isFollowing;
    if (widget.isActive) {
      _initializeVideo();
    }
  }

  @override
  void didUpdateWidget(VideoPlayerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _initializeVideo();
    } else if (!widget.isActive && oldWidget.isActive) {
      _disposeVideo();
    }
  }

  void _initializeVideo() {
    // Use network video URL from the model
    _controller = VideoPlayerController.network(widget.video.videoUrl);
    _controller!.initialize().then((_) {
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
        if (widget.isActive) {
          _controller!.play();
        }
        _controller!.setLooping(true);
      }
    }).catchError((error) {
      // Handle video loading error - show placeholder
      print('Video loading error: $error');
      if (mounted) {
        setState(() {
          _isInitialized = false;
        });
      }
    });
  }

  void _disposeVideo() {
    _controller?.dispose();
    _controller = null;
    _isInitialized = false;
  }

  @override
  void dispose() {
    _disposeVideo();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
    // TODO: Send like/unlike request to AWS
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    // TODO: Send bookmark request to AWS
  }

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
    });
    // TODO: Send follow/unfollow request to AWS
  }

  void _togglePlayPause() {
    if (_controller != null && _controller!.value.isInitialized) {
      setState(() {
        if (_controller!.value.isPlaying) {
          _controller!.pause();
        } else {
          _controller!.play();
        }
      });
    }
  }

  void _showShareOptions() {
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
            const Text(
              'مشاركة الفيديو',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingL),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 4,
              mainAxisSpacing: AppDimensions.paddingM,
              crossAxisSpacing: AppDimensions.paddingM,
              children: [
                _buildShareOption(Icons.copy, 'نسخ الرابط', () {
                  Navigator.pop(context);
                  // Copy link functionality
                }),
                _buildShareOption(Icons.message, 'واتساب', () {
                  Navigator.pop(context);
                  // WhatsApp share
                }),
                _buildShareOption(Icons.facebook, 'فيسبوك', () {
                  Navigator.pop(context);
                  // Facebook share
                }),
                _buildShareOption(Icons.telegram, 'تيليجرام', () {
                  Navigator.pop(context);
                  // Telegram share
                }),
                _buildShareOption(Icons.email, 'إيميل', () {
                  Navigator.pop(context);
                  // Email share
                }),
                _buildShareOption(Icons.sms, 'رسالة نصية', () {
                  Navigator.pop(context);
                  // SMS share
                }),
                _buildShareOption(Icons.download, 'حفظ الفيديو', () {
                  Navigator.pop(context);
                  // Download video
                }),
                _buildShareOption(Icons.more_horiz, 'المزيد', () {
                  Navigator.pop(context);
                  // More options
                }),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingL),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            ),
            child: Icon(
              icon,
              color: AppColors.iconActive,
              size: AppDimensions.iconL,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void _showComments() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusL),
        ),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.3,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: AppDimensions.paddingM),
              Row(
                children: [
                  const Text(
                    'التعليقات',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${widget.video.commentsCount}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.paddingM),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: widget.video.commentsCount > 0 ? widget.video.commentsCount : 10,
                  itemBuilder: (context, index) => Container(
                    margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundImage: CachedNetworkImageProvider(
                            'https://picsum.photos/50/50?random=${index + 50}',
                          ),
                        ),
                        const SizedBox(width: AppDimensions.paddingS),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'مستخدم${index + 1}',
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'منذ ${index + 1}د',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                index % 3 == 0 
                                    ? 'فيديو رائع! أحببته كثيراً 😍'
                                    : index % 3 == 1 
                                        ? 'محتوى ممتاز، استمر! 👏'
                                        : 'هذا مضحك جداً 😂😂',
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // Like comment
                                    },
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.favorite_border,
                                          size: 16,
                                          color: AppColors.textSecondary,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${index * 3 + 1}',
                                          style: const TextStyle(
                                            color: AppColors.textSecondary,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: AppDimensions.paddingM),
                                  GestureDetector(
                                    onTap: () {
                                      // Reply to comment
                                    },
                                    child: const Text(
                                      'رد',
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Comment input
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppColors.divider, width: 0.5),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: CachedNetworkImageProvider(
                        'https://picsum.photos/50/50?random=999',
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingS),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingM,
                          vertical: AppDimensions.paddingS,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                        ),
                        child: const TextField(
                          style: TextStyle(color: AppColors.textPrimary),
                          decoration: InputDecoration(
                            hintText: 'اكتب تعليقاً...',
                            hintStyle: TextStyle(color: AppColors.textHint),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingS),
                    GestureDetector(
                      onTap: () {
                        // Send comment
                      },
                      child: Container(
                        padding: const EdgeInsets.all(AppDimensions.paddingS),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 16,
                        ),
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

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.background,
      child: Stack(
        children: [
          // Video Player or Placeholder
          GestureDetector(
            onTap: _togglePlayPause,
            child: Center(
              child: Stack(
                children: [
                  _isInitialized && _controller != null
                      ? AspectRatio(
                          aspectRatio: _controller!.value.aspectRatio,
                          child: VideoPlayer(_controller!),
                        )
                      : Container(
                          width: double.infinity,
                          height: double.infinity,
                          color: AppColors.surface,
                          child: widget.video.thumbnailUrl != null
                              ? CachedNetworkImage(
                                  imageUrl: widget.video.thumbnailUrl!,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => const Center(
                                    child: Icon(
                                      Icons.play_circle_outline,
                                      size: 64,
                                      color: AppColors.iconInactive,
                                    ),
                                  ),
                                )
                              : const Center(
                                  child: Icon(
                                    Icons.play_circle_outline,
                                    size: 64,
                                    color: AppColors.iconInactive,
                                  ),
                                ),
                        ),
                  
                  // Play/Pause overlay
                  if (_controller != null && _controller!.value.isInitialized && !_controller!.value.isPlaying)
                    const Center(
                      child: Icon(
                        Icons.play_arrow,
                        size: 80,
                        color: Colors.white70,
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Right Side Actions
          Positioned(
            right: AppDimensions.paddingM,
            bottom: 100,
            child: Column(
              children: [
                // Profile Avatar with Follow Button
                Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Navigate to user profile
                      },
                      child: Container(
                        width: AppDimensions.avatarL,
                        height: AppDimensions.avatarL,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.textPrimary,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: widget.video.user.profileImageUrl ?? 'https://via.placeholder.com/64',
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const CircularProgressIndicator(),
                            errorWidget: (context, url, error) => const Icon(Icons.person),
                          ),
                        ),
                      ),
                    ),
                    if (!_isFollowing)
                      Positioned(
                        bottom: -4,
                        right: -4,
                        child: GestureDetector(
                          onTap: _toggleFollow,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.paddingL),

                // Like Button
                _buildActionButton(
                  icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                  count: widget.video.formattedLikes,
                  onTap: _toggleLike,
                  isActive: _isLiked,
                ),

                const SizedBox(height: AppDimensions.paddingL),

                // Comment Button
                _buildActionButton(
                  icon: Icons.chat_bubble_outline,
                  count: widget.video.commentsCount.toString(),
                  onTap: _showComments,
                ),

                const SizedBox(height: AppDimensions.paddingL),

                // Bookmark Button
                _buildActionButton(
                  icon: _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  count: '',
                  onTap: _toggleBookmark,
                  isActive: _isBookmarked,
                ),

                const SizedBox(height: AppDimensions.paddingL),

                // Share Button
                _buildActionButton(
                  icon: Icons.share,
                  count: widget.video.sharesCount.toString(),
                  onTap: _showShareOptions,
                ),
              ],
            ),
          ),

          // Bottom Info
          Positioned(
            left: AppDimensions.paddingM,
            right: 80,
            bottom: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Username
                Row(
                  children: [
                    Text(
                      '@${widget.video.user.username}',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (widget.video.user.isVerified) ...[
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.verified,
                        color: AppColors.primary,
                        size: 16,
                      ),
                    ],
                  ],
                ),
                
                const SizedBox(height: AppDimensions.paddingS),

                // Description
                if (widget.video.description != null)
                  Text(
                    widget.video.description!,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                const SizedBox(height: AppDimensions.paddingS),

                // Hashtags
                if (widget.video.hashtags.isNotEmpty)
                  Wrap(
                    children: widget.video.hashtags.map((hashtag) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        hashtag,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )).toList(),
                  ),

                const SizedBox(height: AppDimensions.paddingS),

                // Music Info
                if (widget.video.musicTitle != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingM,
                      vertical: AppDimensions.paddingS,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.music_note,
                          color: AppColors.textPrimary,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            widget.video.musicTitle!,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 12,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String count,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isActive ? AppColors.primary : AppColors.iconActive,
              size: AppDimensions.iconL,
            ),
          ),
          if (count.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              count,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}