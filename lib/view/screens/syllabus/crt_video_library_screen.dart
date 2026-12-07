import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/url_launcher_util.dart';
import '../../../data/models/crt_video_model.dart';
import '../../../data/repositories/crt_video_repository.dart';
import 'widgets/crt_video_card.dart';
import 'widgets/crt_category_selector.dart';

/// CRT Video Library Screen matching the reference screenshot:
/// - Purple gradient curved header with back button, "CRT Video Library", "Recommended YouTube Videos for Placement Preparation", and YouTube logo pill button
/// - Rounded search bar: "Search videos or topics..."
/// - Horizontal category pills: "All Videos", "Aptitude", "Reasoning", "Verbal", "Programming", "General Awareness"
/// - Section header: "Recommended for You" with a Sort dropdown pill ("Latest", "Most Viewed", "Duration")
/// - Vertically scrollable list of video cards matching the design reference
/// - Tapping card or play button opens YouTube URL via UrlLauncherUtil or shows a SnackBar if unavailable
class CrtVideoLibraryScreen extends StatefulWidget {
  const CrtVideoLibraryScreen({super.key});

  @override
  State<CrtVideoLibraryScreen> createState() => _CrtVideoLibraryScreenState();
}

class _CrtVideoLibraryScreenState extends State<CrtVideoLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();

  static const List<String> _categories = [
    'All Videos',
    'Aptitude',
    'Reasoning',
    'Verbal',
    'Programming',
    'General Awareness',
  ];

  static const List<String> _sortOptions = [
    'Latest',
    'Most Viewed',
    'Duration',
  ];

  String _selectedCategory = 'All Videos';
  String _selectedSort = 'Latest';

  late List<CrtVideoModel> _allVideos;
  List<CrtVideoModel> _displayedVideos = [];

  @override
  void initState() {
    super.initState();
    _allVideos = List<CrtVideoModel>.from(CrtVideoRepository.sampleVideos);
    _applyFilters();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    final query = _searchController.text.trim().toLowerCase();

    List<CrtVideoModel> result = _allVideos.where((v) {
      // Category filter
      final matchesCat = _selectedCategory == 'All Videos' ||
          v.category.toLowerCase() == _selectedCategory.toLowerCase() ||
          v.categoryTag.toLowerCase().contains(_selectedCategory.toLowerCase());

      // Search filter
      final matchesSearch = query.isEmpty ||
          v.title.toLowerCase().contains(query) ||
          v.channelName.toLowerCase().contains(query) ||
          v.categoryTag.toLowerCase().contains(query);

      return matchesCat && matchesSearch;
    }).toList();

    // Sort order
    if (_selectedSort == 'Latest') {
      result.sort((a, b) => a.uploadTimestamp.compareTo(b.uploadTimestamp)); // smaller days ago = more recent
    } else if (_selectedSort == 'Most Viewed') {
      result.sort((a, b) => b.viewsCount.compareTo(a.viewsCount));
    } else if (_selectedSort == 'Duration') {
      result.sort((a, b) => a.duration.compareTo(b.duration));
    }

    setState(() {
      _displayedVideos = result;
    });
  }

  void _onCategorySelected(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void _onSortChanged(String? sort) {
    if (sort != null) {
      _selectedSort = sort;
      _applyFilters();
    }
  }

  Future<void> _handlePlayVideo(CrtVideoModel video) async {
    if (video.youtubeUrl == null || video.youtubeUrl!.trim().isEmpty) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'YouTube URL is not available for this video.',
            style: GoogleFonts.nunito(fontWeight: FontWeight.w600, color: Colors.white),
          ),
          backgroundColor: const Color(0xFF1E1B4B),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    try {
      await UrlLauncherUtil.launchYouTubeVideo(video.youtubeUrl);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Could not launch YouTube video.',
              style: GoogleFonts.nunito(fontWeight: FontWeight.w600, color: Colors.white),
            ),
            backgroundColor: const Color(0xFFEF4444),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Column(
        children: [
          // ── 1. Top Curved Purple Gradient Header ─────────────────────────
          _buildHeader(context),

          // ── 2. Scrollable Body Content ───────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search Bar
                  _buildSearchBar(),

                  const SizedBox(height: 16),

                  // Horizontal Category Pills
                  CrtCategorySelector(
                    categories: _categories,
                    selectedCategory: _selectedCategory,
                    onCategorySelected: _onCategorySelected,
                  ),

                  const SizedBox(height: 20),

                  // "Recommended for You" Title + Sort Dropdown
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Recommended for You',
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF0F172A),
                          letterSpacing: -0.3,
                        ),
                      ),
                      _buildSortDropdown(),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Video Cards List
                  if (_displayedVideos.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: Center(
                        child: Column(
                          children: [
                            const Icon(
                              Icons.video_library_outlined,
                              size: 54,
                              color: Color(0xFF94A3B8),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No videos found',
                              style: GoogleFonts.nunito(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try searching for another topic or selecting "All Videos"',
                              style: GoogleFonts.nunito(
                                fontSize: 13,
                                color: const Color(0xFF94A3B8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ..._displayedVideos.map(
                      (video) => CrtVideoCard(
                        video: video,
                        onTap: () => _handlePlayVideo(video),
                      ),
                    ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header matching reference design ─────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF8B5CF6), // Vibrant purple
            Color(0xFF7C3AED), // Deep violet
            Color(0xFF6D28D9), // Royal purple
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x337C3AED),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
          child: Row(
            children: [
              // Circular Back Arrow Button
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Title and Subtitle Centered in available space
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'CRT Video Library',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Recommended YouTube Videos for Placement Preparation',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.nunito(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.88),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // Right YouTube Logo Pill Button matching Image
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Search Bar matching reference image ──────────────────────────────────
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (_) => _applyFilters(),
        style: GoogleFonts.nunito(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF0F172A),
        ),
        decoration: InputDecoration(
          hintText: 'Search videos or topics...',
          hintStyle: GoogleFonts.nunito(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF94A3B8),
          ),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 14, right: 10),
            child: Icon(
              Icons.search_rounded,
              color: Color(0xFF94A3B8),
              size: 22,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 46,
            minHeight: 46,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Color(0xFF94A3B8),
                    size: 18,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    _applyFilters();
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  // ── Sort Dropdown Pill matching reference image ──────────────────────────
  Widget _buildSortDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedSort,
          isDense: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF64748B),
            size: 18,
          ),
          style: GoogleFonts.nunito(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF475569),
          ),
          items: _sortOptions.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option),
            );
          }).toList(),
          onChanged: _onSortChanged,
        ),
      ),
    );
  }
}
