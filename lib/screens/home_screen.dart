import 'package:flutter/material.dart';
import 'package:movie_ticket_app/services/wishlist_service.dart';
import 'package:movie_ticket_app/screens/search_screen.dart';
import 'package:movie_ticket_app/screens/movie_details_screen.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/services/movie_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/screens/account_screen.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  int _selectedIndex = 0;
  double _currentPage = 0;
  final Set<String> _favoritedIds = {};
  List<String> categories = [
    'Trending',
    'New',
    'Fantasy',
    'Sci-fi',
    'Action',
    'Adventure',
  ];

  final List<Movie> movies = MovieService.movies;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _pageController = PageController(viewportFraction: 0.75);
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });
  }

  Future<void> _loadFavorites() async {
    final favorites = await WishlistService.getWishlist();
    if (mounted) {
      setState(() {
        _favoritedIds.clear();
        _favoritedIds.addAll(favorites);
      });
    }
  }

  Future<void> _toggleFavorite(String id) async {
    await WishlistService.toggleFavorite(id);
    setState(() {
      if (_favoritedIds.contains(id)) {
        _favoritedIds.remove(id);
      } else {
        _favoritedIds.add(id);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hPad = ResponsiveHelper.horizontalPadding(context);
    final titleSize = ResponsiveHelper.sp(context, 24);
    final searchFontSize = ResponsiveHelper.sp(context, 16);
    final categoryFontSize = ResponsiveHelper.sp(context, 16);
    final movieCardHeight = ResponsiveHelper.movieCardHeight(context);
    final topSpacing = ResponsiveHelper.h(context, 80);

    return Scaffold(
      backgroundColor: const Color(0xFF15181D),
      body: Stack(
        children: [
          // Background Color/Glow
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: topSpacing),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Welcome, Tho',
                          style: GoogleFonts.kanit(
                            color: Colors.white,
                            fontSize: titleSize,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AccountScreen(),
                              ),
                            );
                          },
                          child: Image.asset(
                            'assets/images/avatar.png',
                            width: ResponsiveHelper.w(context, 40),
                            height: ResponsiveHelper.w(context, 40),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 30)),

                  // Custom Search Bar
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SearchScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ResponsiveHelper.w(context, 20),
                          vertical: ResponsiveHelper.h(context, 15),
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF21242C),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search,
                              color: Color(0xFFF6B027),
                              size: ResponsiveHelper.w(context, 24),
                            ),
                            SizedBox(width: ResponsiveHelper.w(context, 15)),
                            Text(
                              'Search movie here...',
                              style: GoogleFonts.kanit(
                                color: Colors.white.withValues(alpha: 0.3),
                                fontSize: searchFontSize,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: ResponsiveHelper.h(context, 35)),

                  // Category Tabs
                  SizedBox(
                    height: ResponsiveHelper.h(context, 40),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: hPad),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        bool isSelected = _selectedIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.only(
                              right: ResponsiveHelper.w(context, 15),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: ResponsiveHelper.w(context, 25),
                              vertical: ResponsiveHelper.h(context, 8),
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFFF6B027)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              categories[index],
                              style: GoogleFonts.kanit(
                                color: isSelected
                                    ? Colors.black
                                    : Colors.white24,
                                fontSize: categoryFontSize,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: ResponsiveHelper.h(context, 30)),

                  // Movie PageView — responsive height
                  SizedBox(
                    height: movieCardHeight,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: movies.length,
                      itemBuilder: (context, index) {
                        double scale =
                            (1 - ((_currentPage - index).abs() * 0.15)).clamp(
                              0.8,
                              1.0,
                            );
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MovieDetailsScreen(movie: movies[index]),
                              ),
                            );
                          },
                          child: _buildMovieCard(
                            movie: movies[index],
                            scale: scale,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 10)),
                  // Dynamic Page Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(movies.length, (index) {
                      double difference = (_currentPage - index).abs();
                      double opacity = (1 - difference).clamp(0.3, 1.0);
                      num width = (10 + (1 - difference).clamp(0, 1) * 10)
                          .clamp(10.0, 20.0);

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: width.toDouble(),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFF6B027,
                          ).withValues(alpha: opacity),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 30)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieCard({required Movie movie, required double scale}) {
    bool isFavorited = _favoritedIds.contains(movie.id);

    return Transform.scale(
      scale: scale,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: ResponsiveHelper.h(context, 20)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ResponsiveHelper.w(context, 30)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 15,
              offset: const Offset(0, 10),
            ),
          ],
          image: DecorationImage(
            image: AssetImage('assets/images/${movie.posterImage}'),
            fit: BoxFit.cover,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ResponsiveHelper.w(context, 30)),
          child: Stack(
            children: [
              // Bottom Gradient
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: ResponsiveHelper.h(context, 120),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.8),
                        Colors.black,
                      ],
                    ),
                  ),
                ),
              ),
              // Movie Info
              Positioned(
                bottom: ResponsiveHelper.h(context, 20),
                left: ResponsiveHelper.w(context, 20),
                right: ResponsiveHelper.w(context, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      movie.title,
                      style: GoogleFonts.kanit(
                        color: Colors.white,
                        fontSize: ResponsiveHelper.sp(context, 22),
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: ResponsiveHelper.h(context, 5)),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color(0xFFF6B027),
                          size: 16,
                        ),
                        SizedBox(width: ResponsiveHelper.w(context, 5)),
                        Text(
                          movie.rating,
                          style: GoogleFonts.openSans(
                            color: Colors.white70,
                            fontSize: ResponsiveHelper.sp(context, 14),
                          ),
                        ),
                        SizedBox(width: ResponsiveHelper.w(context, 15)),
                        const Icon(
                          Icons.access_time,
                          color: Colors.white70,
                          size: 16,
                        ),
                        SizedBox(width: ResponsiveHelper.w(context, 5)),
                        Text(
                          movie.duration,
                          style: GoogleFonts.openSans(
                            color: Colors.white70,
                            fontSize: ResponsiveHelper.sp(context, 14),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Favorite icon
              Positioned(
                top: ResponsiveHelper.w(context, 20),
                right: ResponsiveHelper.w(context, 20),
                child: GestureDetector(
                  onTap: () => _toggleFavorite(movie.id),
                  child: Container(
                    padding: EdgeInsets.all(ResponsiveHelper.w(context, 8)),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _favoritedIds.contains(movie.id)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: _favoritedIds.contains(movie.id)
                          ? Colors.red
                          : Colors.white,
                      size: ResponsiveHelper.w(context, 24),
                    ),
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
