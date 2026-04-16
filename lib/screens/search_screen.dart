import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/screens/movie_details_screen.dart';
import 'package:movie_ticket_app/services/movie_service.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    // Initially show all movies as "Top searches"
    _searchResults = MovieService.movies;
  }

  void _onSearchChanged(String query) {
    setState(() {
      _isSearching = query.isNotEmpty;
      if (query.isEmpty) {
        _searchResults = MovieService.movies;
      } else {
        _searchResults = MovieService.movies
            .where((movie) =>
                movie.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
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

                // Search Bar
                _buildSearchBar(),

                SizedBox(height: ResponsiveHelper.h(context, 25)),

                // Content
                Expanded(
                  child: _searchResults.isEmpty
                      ? _buildNotFoundState()
                      : _buildSearchResultsList(),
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
            'Discover',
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

  Widget _buildSearchBar() {
        return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.horizontalPadding(context),
          vertical: ResponsiveHelper.h(context, 10)),
      child: Container(
        height: ResponsiveHelper.h(context, 60),
        padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.w(context, 15)),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: const Color(0xFFF6B027).withValues(alpha: 0.5),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF6B027).withValues(alpha: 0.1),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search,
                color: Color(0xFFF6B027), size: ResponsiveHelper.w(context, 24)),
            SizedBox(width: ResponsiveHelper.w(context, 12)),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                style: GoogleFonts.kanit(
                    color: Colors.white, fontSize: ResponsiveHelper.sp(context, 16)),
                decoration: InputDecoration(
                  hintText: 'Search movie...',
                  hintStyle: GoogleFonts.kanit(
                    color: Colors.white.withValues(alpha: 0.3),
                    fontSize: ResponsiveHelper.sp(context, 16),
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            if (_searchController.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _searchController.clear();
                  _onSearchChanged('');
                },
                child: Container(
                  padding: EdgeInsets.all(ResponsiveHelper.w(context, 4)),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close,
                      color: Colors.white, size: ResponsiveHelper.w(context, 16)),
                ),
              ),
            SizedBox(width: ResponsiveHelper.w(context, 8)),
            Container(
              height: ResponsiveHelper.w(context, 40),
              width: ResponsiveHelper.w(context, 40),
              decoration: const BoxDecoration(
                color: Color(0xFF1E2128),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_forward,
                  color: Colors.white, size: ResponsiveHelper.w(context, 20)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResultsList() {
        return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.horizontalPadding(context) + 4),
          child: Text(
            _isSearching
                ? 'Have ${_searchResults.length} search results'
                : 'Top searches',
            style: GoogleFonts.kanit(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: ResponsiveHelper.sp(context, 15),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        SizedBox(height: ResponsiveHelper.h(context, 20)),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.fromLTRB(
                ResponsiveHelper.horizontalPadding(context), 0,
                ResponsiveHelper.horizontalPadding(context), 100),
            itemCount: _searchResults.length,
            itemBuilder: (context, index) {
              return _buildMovieResultItem(_searchResults[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMovieResultItem(Movie movie) {
        return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MovieDetailsScreen(movie: movie)),
        );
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
                  Text(
                    movie.title,
                    style: GoogleFonts.kanit(
                      color: Colors.white,
                      fontSize: ResponsiveHelper.sp(context, 18),
                      fontWeight: FontWeight.w600,
                    ),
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

  Widget _buildNotFoundState() {
        return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: ResponsiveHelper.horizontalPadding(context) + 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Have 0 search results',
                  style: GoogleFonts.kanit(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: ResponsiveHelper.sp(context, 15),
                  ),
                ),
              ),
            ),
            SizedBox(height: ResponsiveHelper.h(context, 40)),
            // We use the generated 404 image path here
            Image.asset(
              'movie_404_not_found_1776175956813.png',
              width: ResponsiveHelper.w(context, 250),
              errorBuilder: (context, error, stackTrace) => Column(
                children: [
                  Icon(Icons.search_off,
                      size: ResponsiveHelper.w(context, 80), color: Color(0xFFF6B027)),
                  SizedBox(height: ResponsiveHelper.h(context, 20)),
                ],
              ),
            ),
            SizedBox(height: ResponsiveHelper.h(context, 30)),
            Text(
              'Not Found',
              style: GoogleFonts.kanit(
                color: const Color(0xFFF6B027),
                fontSize: ResponsiveHelper.sp(context, 24),
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: ResponsiveHelper.h(context, 12)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.w(context, 40)),
              child: Text(
                'Sorry, the keyword you entered could not be found. Try to check again or search with other keywords.',
                textAlign: TextAlign.center,
                style: GoogleFonts.kanit(
                  color: Colors.white.withValues(alpha: 0.4),
                  fontSize: ResponsiveHelper.sp(context, 14),
                  height: 1.5,
                ),
              ),
            ),
            SizedBox(height: ResponsiveHelper.h(context, 50)),
          ],
        ),
      ),
    );
  }
}
