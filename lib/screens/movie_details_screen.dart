import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/screens/select_seats_screen.dart';
import 'package:movie_ticket_app/services/movie_service.dart';
import 'package:movie_ticket_app/services/wishlist_service.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class MovieDetailsScreen extends StatefulWidget {
  final Movie movie;
  const MovieDetailsScreen({super.key, required this.movie});

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  bool isLiked = false;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _checkIfLiked();
  }

  Future<void> _checkIfLiked() async {
    final liked = await WishlistService.isFavorite(widget.movie.id);
    if (mounted) {
      setState(() {
        isLiked = liked;
      });
    }
  }

  Future<void> _toggleLike() async {
    await WishlistService.toggleFavorite(widget.movie.id);
    if (mounted) {
      setState(() {
        isLiked = !isLiked;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
        final posterHeight = ResponsiveHelper.moviePosterHeight(context);
    final hPad = ResponsiveHelper.horizontalPadding(context);

    return Scaffold(
      backgroundColor: const Color(0xFF15181D),
      body: ResponsiveWrapper(
        backgroundColor: const Color(0xFF15181D),
        child: Stack(
          children: [
            // Background Glow/Image
            Positioned.fill(
              child: Image.asset(
                'assets/images/background.png',
                fit: BoxFit.cover,
              ),
            ),

            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Poster Section — responsive height
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(ResponsiveHelper.w(context, 50)),
                          bottomRight: Radius.circular(ResponsiveHelper.w(context, 50)),
                        ),
                        child: Image.asset(
                          widget.movie.detailImage,
                          width: double.infinity,
                          height: posterHeight,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Glassmorphic buttons
                      SafeArea(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: hPad,
                            vertical: ResponsiveHelper.h(context, 10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: _buildCircleButton(
                                  Icons.arrow_back_ios_new,
                                ),
                              ),
                              GestureDetector(
                                onTap: _toggleLike,
                                child: _buildCircleButton(
                                  isLiked
                                      ? CupertinoIcons.heart_fill
                                      : CupertinoIcons.heart,
                                  iconColor: isLiked ? Colors.red : Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: ResponsiveHelper.h(context, 25)),

                  // Movie Info
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.movie.title,
                              style: GoogleFonts.kanit(
                                color: Colors.white,
                                fontSize: ResponsiveHelper.sp(context, 32),
                                fontWeight: FontWeight.w600,
                                height: 1.1,
                              ),
                            ),
                            SizedBox(height: ResponsiveHelper.h(context, 5)),
                            Text(
                              widget.movie.duration,
                              style: GoogleFonts.kanit(
                                color: const Color(0xFF95989D),
                                fontSize: ResponsiveHelper.sp(context, 16),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: ResponsiveHelper.h(context, 15)),

                        // Genres
                        Wrap(
                          spacing: ResponsiveHelper.w(context, 10),
                          runSpacing: ResponsiveHelper.w(context, 10),
                          children: widget.movie.genres
                              .map((genre) => _buildGenreBadge(genre))
                              .toList(),
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 15)),
                        Row(
                          children: [
                            Icon(Icons.star,
                                color: Color(0xFFF7A911),
                                size: ResponsiveHelper.w(context, 20)),
                            SizedBox(width: ResponsiveHelper.w(context, 5)),
                            Text(
                              widget.movie.rating,
                              style: GoogleFonts.openSans(
                                color: const Color(0xFF95989D),
                                fontSize: ResponsiveHelper.sp(context, 14),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: ResponsiveHelper.w(context, 5)),
                            Flexible(
                              child: Text(
                                widget.movie.votes,
                                style: GoogleFonts.openSans(
                                  color: const Color(0xFF95989D),
                                  fontSize: ResponsiveHelper.sp(context, 14),
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 30)),
                        Divider(color: const Color(0xFF95989D), thickness: 0.5),

                        SizedBox(height: ResponsiveHelper.h(context, 30)),

                        Text(
                          'About the movie',
                          style: GoogleFonts.kanit(
                            color: Colors.white,
                            fontSize: ResponsiveHelper.sp(context, 20),
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.openSans(
                              color: const Color(0xFF95989D),
                              fontSize: ResponsiveHelper.sp(context, 14),
                              height: 1.5,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(
                                text: _isExpanded
                                    ? widget.movie.description
                                    : (widget.movie.description.length > 200
                                          ? '${widget.movie.description.substring(
                                                  0,
                                                  200,
                                                )}...'
                                          : widget.movie.description),
                              ),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _isExpanded = !_isExpanded),
                                  child: Text(
                                    _isExpanded ? ' view less' : ' view more',
                                    style: GoogleFonts.openSans(
                                      color: Colors.white,
                                      fontSize: ResponsiveHelper.sp(context, 14),
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 30)),
                        Text(
                          'Cast',
                          style: GoogleFonts.kanit(
                            color: Colors.white,
                            fontSize: ResponsiveHelper.sp(context, 20),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 15)),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: widget.movie.cast
                                .map(
                                  (c) => _buildCastItem(
                                    c.name,
                                    c.image,
                                    c.character,
                                  ),
                                )
                                .toList(),
                          ),
                        ),

                        SizedBox(height: ResponsiveHelper.h(context, 30)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Reviews',
                              style: GoogleFonts.kanit(
                                color: Colors.white,
                                fontSize: ResponsiveHelper.sp(context, 20),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '173k reviews',
                              style: GoogleFonts.openSans(
                                color: const Color(0xFFCACBCE),
                                fontSize: ResponsiveHelper.sp(context, 14),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 15)),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xFF95989D).withOpacity(.1),
                            borderRadius: BorderRadius.circular(ResponsiveHelper.w(context, 30)),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: hPad,
                              vertical: ResponsiveHelper.h(context, 20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: ResponsiveHelper.w(context, 10),
                                  children: [
                                    Text(
                                      '#Blockbus',
                                      style: GoogleFonts.openSans(
                                        color: Colors.white,
                                        fontSize: ResponsiveHelper.sp(context, 14),
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      '#Inspiring',
                                      style: GoogleFonts.openSans(
                                        color: Colors.white,
                                        fontSize: ResponsiveHelper.sp(context, 14),
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: ResponsiveHelper.h(context, 10)),
                                Text(
                                  'Lorem ipsum dolor sit amet consectetur. Sit imperdiet neque duis eu dignissim nunc. Duis pharetra aliquet metus ullamcorper rhoncus porta accumsan arcu varius. At enim urna fringilla massa sollicitudin et. Nulla a sed ante integer.',
                                  style: GoogleFonts.openSans(
                                    color: Color(0xFF95989D),
                                    fontSize: ResponsiveHelper.sp(context, 14),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: ResponsiveHelper.h(context, 10)),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'By Danny R.',
                                      style: GoogleFonts.openSans(
                                        color: Colors.white,
                                        fontSize: ResponsiveHelper.sp(context, 14),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Color(0xFFF7A911),
                                          size: ResponsiveHelper.w(context, 20),
                                        ),
                                        SizedBox(width: ResponsiveHelper.w(context, 5)),
                                        Text(
                                          '9/10',
                                          style: GoogleFonts.openSans(
                                            color: Colors.white,
                                            fontSize: ResponsiveHelper.sp(context, 14),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 30)),
                        Divider(color: const Color(0xFF95989D), thickness: 0.5),

                        SizedBox(height: ResponsiveHelper.h(context, 30)),
                        Text(
                          'Recommended Movies',
                          style: GoogleFonts.kanit(
                            color: Colors.white,
                            fontSize: ResponsiveHelper.sp(context, 20),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 10)),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: MovieService.movies
                                .where((m) => m.title != widget.movie.title)
                                .take(4)
                                .map((m) => _buildRecommendedMovieItem(m))
                                .toList(),
                          ),
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 20)),
                        CustomButton(
                          text: 'Select Seats',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    SelectSeatsScreen(movie: widget.movie),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: ResponsiveHelper.h(context, 20)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircleButton(IconData icon, {Color iconColor = Colors.white}) {
        final size = ResponsiveHelper.w(context, 50);
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Icon(icon, color: iconColor, size: ResponsiveHelper.w(context, 22)),
    );
  }

  Widget _buildGenreBadge(String text) {
        return Container(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.w(context, 18), vertical: ResponsiveHelper.h(context, 8)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF95989D).withOpacity(0.5)),
      ),
      child: Text(
        text,
        style: GoogleFonts.kanit(
          color: const Color(0xFF95989D),
          fontSize: ResponsiveHelper.sp(context, 14),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildCastItem(String name, String image, String character) {
        return Padding(
      padding: EdgeInsets.only(right: ResponsiveHelper.w(context, 20)),
      child: Column(
        children: [
          CircleAvatar(
              radius: ResponsiveHelper.w(context, 35), backgroundImage: AssetImage(image)),
          SizedBox(height: ResponsiveHelper.h(context, 8)),
          Text(
            name,
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 12),
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            character,
            style: GoogleFonts.kanit(
              color: const Color(0xFF95989D),
              fontSize: ResponsiveHelper.sp(context, 10),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedMovieItem(Movie movie) {
        final posterWidth = ResponsiveHelper.w(context, 140);
    final posterHeight = ResponsiveHelper.h(context, 200);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.w(context, 10)),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovieDetailsScreen(movie: movie),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(ResponsiveHelper.w(context, 20)),
              child: Image.asset(
                'assets/images/${movie.posterImage}',
                height: posterHeight,
                width: posterWidth,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: ResponsiveHelper.h(context, 8)),
            Row(
              children: [
                Icon(Icons.star,
                    color: Color(0xFFF7A911), size: ResponsiveHelper.w(context, 20)),
                SizedBox(width: ResponsiveHelper.w(context, 5)),
                Text(
                  movie.rating,
                  style: GoogleFonts.kanit(
                    color: Colors.white,
                    fontSize: ResponsiveHelper.sp(context, 12),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: ResponsiveHelper.h(context, 5)),
            SizedBox(
              width: posterWidth,
              child: Text(
                movie.title,
                style: GoogleFonts.kanit(
                  color: Colors.white,
                  fontSize: ResponsiveHelper.sp(context, 14),
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
