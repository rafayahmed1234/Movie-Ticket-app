import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/screens/main_screen.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class TicketDetailScreen extends StatelessWidget {
  final Movie movie;
  final List<String> selectedSeats;
  final String date;
  final String time;

  const TicketDetailScreen({
    super.key,
    required this.movie,
    required this.selectedSeats,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: const Color(0xFF15181D),
      body: ResponsiveWrapper(
        backgroundColor: const Color(0xFF15181D),
        child: Stack(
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
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                          horizontal: ResponsiveHelper.horizontalPadding(context) + 4),
                      child: Column(
                        children: [
                          SizedBox(height: ResponsiveHelper.h(context, 40)),

                          // Success Icon
                          _buildSuccessIcon(context),
                          SizedBox(height: ResponsiveHelper.h(context, 18)),

                          // Success Text
                          Text(
                            'Tickets Booked Succesfully!',
                            style: GoogleFonts.kanit(
                              color: const Color(0xFFF6B027),
                              fontSize: ResponsiveHelper.sp(context, 22),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 30)),

                          // Ticket Card
                          _buildTicketCard(context),
                          SizedBox(height: ResponsiveHelper.h(context, 28)),

                          // View all Tickets
                          GestureDetector(
                            onTap: () {
                              // Navigate to tickets tab
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainScreen(),
                                ),
                                (route) => false,
                              );
                            },
                            child: Text(
                              'View all Tickets',
                              style: GoogleFonts.kanit(
                                color: const Color(0xFFF6B027),
                                fontSize: ResponsiveHelper.sp(context, 15),
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFFF6B027),
                              ),
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 30)),
                        ],
                      ),
                    ),
                  ),

                  // Home Button
                  _buildHomeButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Success Icon ────────────────────────────────────────
  Widget _buildSuccessIcon(BuildContext context) {
        final size = ResponsiveHelper.w(context, 72);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFFF6B027), Color(0xFFD4901E)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF6B027).withOpacity(0.4),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        Icons.check_circle,
        color: Colors.white,
        size: ResponsiveHelper.w(context, 42),
      ),
    );
  }

  // ─── Ticket Card ─────────────────────────────────────────
  Widget _buildTicketCard(BuildContext context) {
        return Column(
      children: [
        // Top section: Movie info + Booking details
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              // Movie Info Row
              Padding(
                padding: EdgeInsets.all(ResponsiveHelper.w(context, 16)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Movie Poster
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        movie.posterImage.contains('assets')
                            ? movie.posterImage
                            : 'assets/images/${movie.posterImage}',
                        width: ResponsiveHelper.w(context, 90),
                        height: ResponsiveHelper.h(context, 120),
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: ResponsiveHelper.w(context, 14)),
                    // Movie Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: ResponsiveHelper.h(context, 2)),
                          Text(
                            movie.title,
                            style: GoogleFonts.kanit(
                              color: Colors.black,
                              fontSize: ResponsiveHelper.sp(context, 19),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 8)),
                          // Tags
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              _buildTag(context, '16+'),
                              _buildTag(context, 'ENG'),
                              _buildTag(context, 'SUB/VIETNAMESE'),
                            ],
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 10)),
                          Text(
                            movie.genres.join(' . '),
                            style: GoogleFonts.kanit(
                              color: Colors.black.withOpacity(0.5),
                              fontSize: ResponsiveHelper.sp(context, 13),
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 3)),
                          Text(
                            movie.duration,
                            style: GoogleFonts.kanit(
                              color: Colors.black.withOpacity(0.5),
                              fontSize: ResponsiveHelper.sp(context, 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Booking Details
              Padding(
                padding: EdgeInsets.fromLTRB(ResponsiveHelper.w(context, 16),
                    ResponsiveHelper.h(context, 6), ResponsiveHelper.w(context, 16), ResponsiveHelper.h(context, 16)),
                child: Column(
                  children: [
                    _buildDetailRow(context, 'CINEMA', 'CGV Pearl Plaza'),
                    SizedBox(height: ResponsiveHelper.h(context, 12)),
                    _buildDetailRow(context, 'DATE', date),
                    SizedBox(height: ResponsiveHelper.h(context, 12)),
                    _buildDetailRow(context, 'TIME', time),
                    SizedBox(height: ResponsiveHelper.h(context, 12)),
                    _buildDetailRow(
                        context, 'SEATS', selectedSeats.join(', ')),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Tear Line with circle cutouts
        _buildTearLine(context),

        // Barcode Section
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
              ResponsiveHelper.w(context, 30), ResponsiveHelper.h(context, 16), ResponsiveHelper.w(context, 30), ResponsiveHelper.h(context, 28)),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: _buildBarcode(context),
        ),
      ],
    );
  }

  Widget _buildTag(BuildContext context, String label) {
        return Container(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.w(context, 9), vertical: ResponsiveHelper.h(context, 2)),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black.withOpacity(0.3), width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: GoogleFonts.kanit(
          color: Colors.black.withOpacity(0.6),
          fontSize: ResponsiveHelper.sp(context, 10),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
        return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.kanit(
            color: Colors.black.withOpacity(0.4),
            fontSize: ResponsiveHelper.sp(context, 13),
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: GoogleFonts.kanit(
              color: Colors.black,
              fontSize: ResponsiveHelper.sp(context, 14),
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // ─── Tear Line ───────────────────────────────────────────
  Widget _buildTearLine(BuildContext context) {
    return SizedBox(
      height: 28,
      child: Stack(
        children: [
          // White background fill
          Positioned.fill(
            child: Container(color: Colors.white),
          ),

          // Dashed line
          Positioned.fill(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Row(
                    children: List.generate(
                      (constraints.maxWidth / 10).floor(),
                      (index) => Container(
                        width: 5,
                        height: 1.5,
                        margin: const EdgeInsets.symmetric(horizontal: 2.5),
                        color: Colors.grey.withOpacity(0.4),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Left circle cutout
          Positioned(
            left: -14,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: Color(0xFF15181D),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          // Right circle cutout
          Positioned(
            right: -14,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: Color(0xFF15181D),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Barcode ─────────────────────────────────────────────
  Widget _buildBarcode(BuildContext context) {
        // Generate a fake barcode pattern
    final List<double> barWidths = [
      2, 1, 3, 1, 2, 1, 1, 3, 2, 1,
      1, 2, 3, 1, 1, 2, 1, 3, 1, 2,
      1, 1, 3, 2, 1, 2, 1, 1, 3, 1,
      2, 1, 3, 1, 2, 1, 1, 2, 3, 1,
      1, 2, 1, 3, 1, 2, 1, 1, 3, 2,
    ];

    return SizedBox(
      height: ResponsiveHelper.h(context, 70),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: barWidths.asMap().entries.map((entry) {
          bool isBar = entry.key % 2 == 0;
          return Container(
            width: entry.value,
            margin: const EdgeInsets.symmetric(horizontal: 0.5),
            color: isBar ? Colors.black : Colors.transparent,
          );
        }).toList(),
      ),
    );
  }

  // ─── Home Button ─────────────────────────────────────────
  Widget _buildHomeButton(BuildContext context) {
        return Padding(
      padding: EdgeInsets.fromLTRB(
          ResponsiveHelper.horizontalPadding(context) + 4, 10,
          ResponsiveHelper.horizontalPadding(context) + 4, 20),
      child: CustomButton(
        text: 'Home',
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const MainScreen(),
            ),
            (route) => false,
          );
        },
      ),
    );
  }
}
