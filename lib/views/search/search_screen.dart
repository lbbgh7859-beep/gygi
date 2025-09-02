import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';

  final List<String> _trendingHashtags = [
    '#ترفيه',
    '#كوميدي',
    '#رقص',
    '#طبخ',
    '#رياضة',
    '#موسيقى',
    '#فن',
    '#تعليم',
    '#سفر',
    '#موضة',
    '#جمال',
    '#تقنية',
  ];

  final List<String> _recentSearches = [
    'أحمد محمد',
    'رقص شعبي',
    'طبخ سريع',
    'كوميديا',
    'موسيقى عربية',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    setState(() {
      _searchQuery = query;
      _isSearching = query.isNotEmpty;
    });
    // TODO: Implement actual search functionality
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _isSearching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back,
                      color: AppColors.iconActive,
                      size: AppDimensions.iconL,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.paddingM),
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(color: AppColors.textPrimary),
                        decoration: InputDecoration(
                          hintText: 'البحث في Bix...',
                          hintStyle: const TextStyle(color: AppColors.textHint),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppColors.iconInactive,
                            size: AppDimensions.iconM,
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? GestureDetector(
                                  onTap: _clearSearch,
                                  child: const Icon(
                                    Icons.clear,
                                    color: AppColors.iconInactive,
                                    size: AppDimensions.iconM,
                                  ),
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingM,
                            vertical: AppDimensions.paddingS,
                          ),
                        ),
                        onChanged: _performSearch,
                        onSubmitted: _performSearch,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: _isSearching ? _buildSearchResults() : _buildDiscoverContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoverContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recent Searches
          if (_recentSearches.isNotEmpty) ...[
            const Text(
              'عمليات البحث الأخيرة',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingM),
            ..._recentSearches.map((search) => ListTile(
              leading: const Icon(
                Icons.history,
                color: AppColors.iconInactive,
                size: AppDimensions.iconM,
              ),
              title: Text(
                search,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                ),
              ),
              trailing: GestureDetector(
                onTap: () {
                  setState(() {
                    _recentSearches.remove(search);
                  });
                },
                child: const Icon(
                  Icons.close,
                  color: AppColors.iconInactive,
                  size: AppDimensions.iconS,
                ),
              ),
              onTap: () {
                _searchController.text = search;
                _performSearch(search);
              },
            )),
            const SizedBox(height: AppDimensions.paddingL),
          ],

          // Trending Hashtags
          const Text(
            'الهاشتاجات الرائجة',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingM),
          Wrap(
            spacing: AppDimensions.paddingS,
            runSpacing: AppDimensions.paddingS,
            children: _trendingHashtags.map((hashtag) => GestureDetector(
              onTap: () {
                _searchController.text = hashtag;
                _performSearch(hashtag);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingM,
                  vertical: AppDimensions.paddingS,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  border: Border.all(
                    color: AppColors.divider,
                    width: 1,
                  ),
                ),
                child: Text(
                  hashtag,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Column(
      children: [
        // Search Tabs
        Container(
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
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
              Tab(text: 'المستخدمون'),
              Tab(text: 'الفيديوهات'),
              Tab(text: 'الهاشتاجات'),
            ],
          ),
        ),

        // Search Results
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildAllResults(),
              _buildUsersResults(),
              _buildVideosResults(),
              _buildHashtagsResults(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAllResults() {
    return ListView(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      children: [
        // Top Users
        const Text(
          'المستخدمون',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.paddingS),
        ...List.generate(3, (index) => _buildUserItem(index)),
      ],
    );
  }

  Widget _buildUsersResults() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: 20,
      itemBuilder: (context, index) => _buildUserItem(index),
    );
  }

  Widget _buildVideosResults() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingS),
      child: MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: AppDimensions.paddingS,
        crossAxisSpacing: AppDimensions.paddingS,
        itemCount: 20,
        itemBuilder: (context, index) => _buildVideoThumbnail(index),
      ),
    );
  }

  Widget _buildHashtagsResults() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: 15,
      itemBuilder: (context, index) => ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          ),
          child: const Icon(
            Icons.tag,
            color: AppColors.primary,
            size: AppDimensions.iconM,
          ),
        ),
        title: Text(
          '#${_trendingHashtags[index % _trendingHashtags.length].substring(1)}',
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          '${(index + 1) * 1234} فيديو',
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
        onTap: () {
          // Navigate to hashtag page
        },
      ),
    );
  }

  Widget _buildUserItem(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
      child: ListTile(
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: CachedNetworkImageProvider(
            'https://picsum.photos/100/100?random=${index + 200}',
          ),
        ),
        title: Row(
          children: [
            Text(
              'مستخدم${index + 1}',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (index % 3 == 0) ...[
              const SizedBox(width: 4),
              const Icon(
                Icons.verified,
                color: AppColors.primary,
                size: 16,
              ),
            ],
          ],
        ),
        subtitle: Text(
          '@user${index + 1} • ${(index + 1) * 12}K متابع',
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingM,
            vertical: AppDimensions.paddingS,
          ),
          decoration: BoxDecoration(
            color: index % 2 == 0 ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            border: index % 2 != 0 ? Border.all(color: AppColors.divider) : null,
          ),
          child: Text(
            index % 2 == 0 ? 'متابعة' : 'يتابعك',
            style: TextStyle(
              color: index % 2 == 0 ? Colors.white : AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        onTap: () {
          // Navigate to user profile
        },
      ),
    );
  }

  Widget _buildVideoThumbnail(int index) {
    final heights = [150.0, 200.0, 120.0, 180.0, 160.0];
    final height = heights[index % heights.length];
    
    return GestureDetector(
      onTap: () {
        // Navigate to video player
      },
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          color: AppColors.surface,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          child: Stack(
            children: [
              CachedNetworkImage(
                imageUrl: 'https://picsum.photos/200/300?random=${index + 300}',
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
              const Positioned(
                top: AppDimensions.paddingS,
                right: AppDimensions.paddingS,
                child: Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: AppDimensions.iconM,
                ),
              ),
              Positioned(
                bottom: AppDimensions.paddingS,
                left: AppDimensions.paddingS,
                child: Text(
                  '${(index + 1) * 567}',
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
}