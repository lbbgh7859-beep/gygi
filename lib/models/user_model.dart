class UserModel {
  final String id;
  final String username;
  final String displayName;
  final String email;
  final String? profileImageUrl;
  final String? bio;
  final int followersCount;
  final int followingCount;
  final int videosCount;
  final int likesCount;
  final bool isVerified;
  final bool isFollowing;
  final DateTime createdAt;
  final DateTime? lastActiveAt;
  final int coinsBalance;
  final int level;
  final String? location;
  final String? website;

  UserModel({
    required this.id,
    required this.username,
    required this.displayName,
    required this.email,
    this.profileImageUrl,
    this.bio,
    this.followersCount = 0,
    this.followingCount = 0,
    this.videosCount = 0,
    this.likesCount = 0,
    this.isVerified = false,
    this.isFollowing = false,
    required this.createdAt,
    this.lastActiveAt,
    this.coinsBalance = 0,
    this.level = 1,
    this.location,
    this.website,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      displayName: json['displayName'] ?? '',
      email: json['email'] ?? '',
      profileImageUrl: json['profileImageUrl'],
      bio: json['bio'],
      followersCount: json['followersCount'] ?? 0,
      followingCount: json['followingCount'] ?? 0,
      videosCount: json['videosCount'] ?? 0,
      likesCount: json['likesCount'] ?? 0,
      isVerified: json['isVerified'] ?? false,
      isFollowing: json['isFollowing'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      lastActiveAt: json['lastActiveAt'] != null 
          ? DateTime.parse(json['lastActiveAt']) 
          : null,
      coinsBalance: json['coinsBalance'] ?? 0,
      level: json['level'] ?? 1,
      location: json['location'],
      website: json['website'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'displayName': displayName,
      'email': email,
      'profileImageUrl': profileImageUrl,
      'bio': bio,
      'followersCount': followersCount,
      'followingCount': followingCount,
      'videosCount': videosCount,
      'likesCount': likesCount,
      'isVerified': isVerified,
      'isFollowing': isFollowing,
      'createdAt': createdAt.toIso8601String(),
      'lastActiveAt': lastActiveAt?.toIso8601String(),
      'coinsBalance': coinsBalance,
      'level': level,
      'location': location,
      'website': website,
    };
  }

  UserModel copyWith({
    String? id,
    String? username,
    String? displayName,
    String? email,
    String? profileImageUrl,
    String? bio,
    int? followersCount,
    int? followingCount,
    int? videosCount,
    int? likesCount,
    bool? isVerified,
    bool? isFollowing,
    DateTime? createdAt,
    DateTime? lastActiveAt,
    int? coinsBalance,
    int? level,
    String? location,
    String? website,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      bio: bio ?? this.bio,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      videosCount: videosCount ?? this.videosCount,
      likesCount: likesCount ?? this.likesCount,
      isVerified: isVerified ?? this.isVerified,
      isFollowing: isFollowing ?? this.isFollowing,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      coinsBalance: coinsBalance ?? this.coinsBalance,
      level: level ?? this.level,
      location: location ?? this.location,
      website: website ?? this.website,
    );
  }
}