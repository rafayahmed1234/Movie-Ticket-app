import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/screens/movie_details_screen.dart';
import 'package:movie_ticket_app/services/movie_service.dart';
import 'package:movie_ticket_app/services/wishlist_service.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Movie> _wishlistMovies = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadWishlist();
  }

  Future<void> _loadWishlist() async {
    setState(() => _isLoading = true);
    final ids = await WishlistService.getWishlist();
    final allMovies = MovieService.movies;
    
    setState(() {
      _wishlistMovies = allMovies
          .where((movie) => ids.contains(movie.id))
          .toList();
      _isLoading = false;
    });
  }

  Future<void> _toggleFavorite(String id) async {
    await WishlistService.toggleFavorite(id);
    _loadWishlist();
  }

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: const Color(0xFF15181D),
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                _buildHeader(context),

                SizedBox(height: ResponsiveHelper.h(context, 10)),

                // Content
                Expanded(
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator(color: Color(0xFFF6B027)))
                      : _wishlistMovies.isEmpty
                          ? _buildEmptyState()
                          : _buildWishlistList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
        return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.horizontalPadding(context),
          vertical: ResponsiveHelper.h(context, 15)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              child: Container(
                height: ResponsiveHelper.w(context, 45),
                width: ResponsiveHelper.w(context, 45),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back_ios_new,
                    color: Colors.white, size: ResponsiveHelper.w(context, 20)),
              ),
            ),
          ),
          Text(
            'My Wishlist',
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 24),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistList() {
        return ListView.builder(
      padding: EdgeInsets.fromLTRB(
          ResponsiveHelper.horizontalPadding(context), 0,
          ResponsiveHelper.horizontalPadding(context), 100),
      itemCount: _wishlistMovies.length,
      itemBuilder: (context, index) {
        return _buildWishlistItem(_wishlistMovies[index]);
      },
    );
  }

  Widget _buildWishlistItem(Movie movie) {
        return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MovieDetailsScreen(movie: movie)),
        ).then((_) => _loadWishlist()); // Refresh when coming back
      },
      child: Container(
        margin: EdgeInsets.only(bottom: ResponsiveHelper.h(context, 20)),
        padding: EdgeInsets.all(ResponsiveHelper.w(context, 12)),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2128).withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/${movie.posterImage}',
                width: ResponsiveHelper.w(context, 90),
                height: ResponsiveHelper.h(context, 120),
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: ResponsiveHelper.w(context, 16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          movie.title,
                          style: GoogleFonts.kanit(
                            color: Colors.white,
                            fontSize: ResponsiveHelper.sp(context, 18),
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _toggleFavorite(movie.title),
                        child: Container(
                          padding: EdgeInsets.all(ResponsiveHelper.w(context, 6)),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.favorite,
                            color: Color(0xFFF6B027),
                            size: ResponsiveHelper.w(context, 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 6)),
                  Text(
                    movie.duration,
                    style: GoogleFonts.kanit(
                      color: Colors.white.withValues(alpha: 0.4),
                      fontSize: ResponsiveHelper.sp(context, 13),
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 4)),
                  Text(
                    movie.genres.join(' . '),
                    style: GoogleFonts.kanit(
                      color: Colors.white.withValues(alpha: 0.4),
                      fontSize: ResponsiveHelper.sp(context, 13),
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 10)),
                  Row(
                    children: [
                      Icon(Icons.star,
                          color: Color(0xFFF6B027),
                          size: ResponsiveHelper.w(context, 18)),
                      SizedBox(width: ResponsiveHelper.w(context, 6)),
                      Text(
                        movie.rating,
                        style: GoogleFonts.kanit(
                          color: const Color(0xFFF6B027),
                          fontSize: ResponsiveHelper.sp(context, 14),
                          fontWeight: FontWeight.w600,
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
    );
  }

  Widget _buildEmptyState() {
        return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: ResponsiveHelper.w(context, 80),
            color: Colors.white.withValues(alpha: 0.1),
          ),
          SizedBox(height: ResponsiveHelper.h(context, 20)),
          Text(
            'Your wishlist is empty',
            style: GoogleFonts.kanit(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: ResponsiveHelper.sp(context, 18),
            ),
          ),
          SizedBox(height: ResponsiveHelper.h(context, 10)),
          Text(
            'Add some movies to your wishlist\nto see them here.',
            textAlign: TextAlign.center,
            style: GoogleFonts.kanit(
              color: Colors.white.withValues(alpha: 0.3),
              fontSize: ResponsiveHelper.sp(context, 14),
            ),
          ),
        ],
      ),
    );
  }
}
