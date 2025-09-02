import 'user_model.dart';

class VideoModel {
  final String id;
  final String userId;
  final String videoUrl;
  final String? thumbnailUrl;
  final String title;
  final String? description;
  final List<String> hashtags;
  final String? musicId;
  final String? musicTitle;
  final String? musicArtist;
  final int duration;
  final int viewsCount;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final bool isLiked;
  final bool isBookmarked;
  final DateTime createdAt;
  final UserModel user;
  final List<String> effects;
  final String? location;
  final bool isPrivate;
  final bool allowComments;
  final bool allowDuet;
  final bool allowStitch;
  final double aspectRatio;
  final String quality;

  VideoModel({
    required this.id,
    required this.userId,
    required this.videoUrl,
    this.thumbnailUrl,
    required this.title,
    this.description,
    this.hashtags = const [],
    this.musicId,
    this.musicTitle,
    this.musicArtist,
    required this.duration,
    this.viewsCount = 0,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isLiked = false,
    this.isBookmarked = false,
    required this.createdAt,
    required this.user,
    this.effects = const [],
    this.location,
    this.isPrivate = false,
    this.allowComments = true,
    this.allowDuet = true,
    this.allowStitch = true,
    this.aspectRatio = 9 / 16,
    this.quality = 'HD',
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      thumbnailUrl: json['thumbnailUrl'],
      title: json['title'] ?? '',
      description: json['description'],
      hashtags: List<String>.from(json['hashtags'] ?? []),
      musicId: json['musicId'],
      musicTitle: json['musicTitle'],
      musicArtist: json['musicArtist'],
      duration: json['duration'] ?? 0,
      viewsCount: json['viewsCount'] ?? 0,
      likesCount: json['likesCount'] ?? 0,
      commentsCount: json['commentsCount'] ?? 0,
      sharesCount: json['sharesCount'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      isBookmarked: json['isBookmarked'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      user: UserModel.fromJson(json['user']),
      effects: List<String>.from(json['effects'] ?? []),
      location: json['location'],
      isPrivate: json['isPrivate'] ?? false,
      allowComments: json['allowComments'] ?? true,
      allowDuet: json['allowDuet'] ?? true,
      allowStitch: json['allowStitch'] ?? true,
      aspectRatio: json['aspectRatio']?.toDouble() ?? 9 / 16,
      quality: json['quality'] ?? 'HD',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'videoUrl': videoUrl,
      'thumbnailUrl': thumbnailUrl,
      'title': title,
      'description': description,
      'hashtags': hashtags,
      'musicId': musicId,
      'musicTitle': musicTitle,
      'musicArtist': musicArtist,
      'duration': duration,
      'viewsCount': viewsCount,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'sharesCount': sharesCount,
      'isLiked': isLiked,
      'isBookmarked': isBookmarked,
      'createdAt': createdAt.toIso8601String(),
      'user': user.toJson(),
      'effects': effects,
      'location': location,
      'isPrivate': isPrivate,
      'allowComments': allowComments,
      'allowDuet': allowDuet,
      'allowStitch': allowStitch,
      'aspectRatio': aspectRatio,
      'quality': quality,
    };
  }

  VideoModel copyWith({
    String? id,
    String? userId,
    String? videoUrl,
    String? thumbnailUrl,
    String? title,
    String? description,
    List<String>? hashtags,
    String? musicId,
    String? musicTitle,
    String? musicArtist,
    int? duration,
    int? viewsCount,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
    bool? isLiked,
    bool? isBookmarked,
    DateTime? createdAt,
    UserModel? user,
    List<String>? effects,
    String? location,
    bool? isPrivate,
    bool? allowComments,
    bool? allowDuet,
    bool? allowStitch,
    double? aspectRatio,
    String? quality,
  }) {
    return VideoModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      videoUrl: videoUrl ?? this.videoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      title: title ?? this.title,
      description: description ?? this.description,
      hashtags: hashtags ?? this.hashtags,
      musicId: musicId ?? this.musicId,
      musicTitle: musicTitle ?? this.musicTitle,
      musicArtist: musicArtist ?? this.musicArtist,
      duration: duration ?? this.duration,
      viewsCount: viewsCount ?? this.viewsCount,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
      effects: effects ?? this.effects,
      location: location ?? this.location,
      isPrivate: isPrivate ?? this.isPrivate,
      allowComments: allowComments ?? this.allowComments,
      allowDuet: allowDuet ?? this.allowDuet,
      allowStitch: allowStitch ?? this.allowStitch,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      quality: quality ?? this.quality,
    );
  }

  String get formattedDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String get formattedViews {
    if (viewsCount >= 1000000) {
      return '${(viewsCount / 1000000).toStringAsFixed(1)}M';
    } else if (viewsCount >= 1000) {
      return '${(viewsCount / 1000).toStringAsFixed(1)}K';
    }
    return viewsCount.toString();
  }

  String get formattedLikes {
    if (likesCount >= 1000000) {
      return '${(likesCount / 1000000).toStringAsFixed(1)}M';
    } else if (likesCount >= 1000) {
      return '${(likesCount / 1000).toStringAsFixed(1)}K';
    }
    return likesCount.toString();
  }
}