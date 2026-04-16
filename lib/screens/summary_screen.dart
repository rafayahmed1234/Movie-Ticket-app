import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/screens/checkout_screen.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class SummaryScreen extends StatefulWidget {
  final Movie movie;
  final List<String> selectedSeats;
  final String date;
  final String time;

  const SummaryScreen({
    super.key,
    required this.movie,
    required this.selectedSeats,
    required this.date,
    required this.time,
  });

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  int _currentVoucherPage = 0;
  final PageController _voucherController = PageController(
    viewportFraction: 0.55,
  );

  final List<Map<String, String>> _vouchers = [
    {
      'title': 'Discount 30%',
      'desc': 'Ap dung giao dich tu 0đ',
      'expiry': 'HSD: 23:59 03/05/2023',
    },
    {
      'title': 'Discount 30%',
      'desc': 'Ap dung giao dich tu 0đ',
      'expiry': 'HSD: 23:59 03/05/2023',
    },
    {
      'title': 'Discount 20%',
      'desc': 'Ap dung giao dich tu 100.000đ',
      'expiry': 'HSD: 23:59 03/05/2023',
    },
  ];

  @override
  void dispose() {
    _voucherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
        double pricePerSeat = 120000;
    double subtotal = widget.selectedSeats.length * pricePerSeat;
    double chargeFees = 0;
    double total = subtotal + chargeFees;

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
                  _buildHeader(context),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: ResponsiveHelper.h(context, 10)),
                          // Movie Info Card
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: ResponsiveHelper.horizontalPadding(context)),
                            child: _buildMovieInfoCard(),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 5)),

                          // Booking Details
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: ResponsiveHelper.horizontalPadding(context)),
                            child: _buildBookingDetails(),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 5)),

                          // Summary Price Card
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: ResponsiveHelper.horizontalPadding(context)),
                            child: _buildPriceSummary(
                              subtotal,
                              chargeFees,
                              total,
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 25)),

                          // Voucher Section
                          _buildVoucherSection(),
                          SizedBox(height: ResponsiveHelper.h(context, 20)),
                        ],
                      ),
                    ),
                  ),

                  // Checkout Button
                  _buildCheckoutButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Header ──────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
        return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.horizontalPadding(context),
          vertical: ResponsiveHelper.h(context, 12)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: ResponsiveHelper.w(context, 42),
                width: ResponsiveHelper.w(context, 42),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: ResponsiveHelper.w(context, 18),
                ),
              ),
            ),
          ),
          Text(
            'Summary',
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 22),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Movie Info Card ─────────────────────────────────────
  Widget _buildMovieInfoCard() {
        final posterW = ResponsiveHelper.w(context, 100);
    final posterH = ResponsiveHelper.h(context, 140);
    return Container(
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 16)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withOpacity(0.85),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
        ),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.06), width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Movie Poster
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              widget.movie.posterImage.contains('assets')
                  ? widget.movie.posterImage
                  : 'assets/images/${widget.movie.posterImage}',
              width: posterW,
              height: posterH,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: ResponsiveHelper.w(context, 14)),
          // Movie Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: ResponsiveHelper.h(context, 4)),
                Text(
                  widget.movie.title,
                  style: GoogleFonts.kanit(
                    color: Colors.white,
                    fontSize: ResponsiveHelper.sp(context, 20),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ResponsiveHelper.h(context, 8)),
                // Tags Row
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _buildTag('16+'),
                    _buildTag('ENG'),
                    _buildTag('SUB/VIETNAMESE'),
                  ],
                ),
                SizedBox(height: ResponsiveHelper.h(context, 10)),
                Text(
                  widget.movie.genres.join(' . '),
                  style: GoogleFonts.kanit(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: ResponsiveHelper.sp(context, 13),
                  ),
                ),
                SizedBox(height: ResponsiveHelper.h(context, 4)),
                Text(
                  widget.movie.duration,
                  style: GoogleFonts.kanit(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: ResponsiveHelper.sp(context, 13),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String label) {
        return Container(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.w(context, 10), vertical: ResponsiveHelper.h(context, 3)),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: GoogleFonts.kanit(
          color: Colors.white.withOpacity(0.8),
          fontSize: ResponsiveHelper.sp(context, 11),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  // ─── Booking Details ─────────────────────────────────────
  Widget _buildBookingDetails() {
        return Container(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.w(context, 16), vertical: ResponsiveHelper.h(context, 14)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withOpacity(0.85),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.06), width: 1),
        ),
      ),
      child: Column(
        children: [
          _buildDetailRow('CINEMA', 'CGV Pearl Plaza'),
          _buildDivider(),
          _buildDetailRow('DATE', '21 March, 2023'),
          _buildDivider(),
          _buildDetailRow('TIME', widget.time),
          _buildDivider(),
          _buildDetailRow('SEATS', widget.selectedSeats.join(', ')),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
        return Padding(
      padding: EdgeInsets.symmetric(vertical: ResponsiveHelper.h(context, 10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.kanit(
              color: Colors.white.withOpacity(0.45),
              fontSize: ResponsiveHelper.sp(context, 13),
              fontWeight: FontWeight.w400,
              letterSpacing: 0.5,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: GoogleFonts.kanit(
                color: Colors.white,
                fontSize: ResponsiveHelper.sp(context, 14),
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.white.withOpacity(0.08),
      height: 1,
      thickness: 1,
    );
  }

  // ─── Price Summary ───────────────────────────────────────
  Widget _buildPriceSummary(double subtotal, double chargeFees, double total) {
        return Container(
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 16)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withOpacity(0.85),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SUMMARY',
            style: GoogleFonts.kanit(
              color: Colors.white.withOpacity(0.45),
              fontSize: ResponsiveHelper.sp(context, 13),
              fontWeight: FontWeight.w400,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: ResponsiveHelper.h(context, 10)),
          _buildPriceRow('Sub-total', _formatCurrency(subtotal)),
          SizedBox(height: ResponsiveHelper.h(context, 8)),
          _buildPriceRow('Charge fees', _formatCurrency(chargeFees)),
          SizedBox(height: ResponsiveHelper.h(context, 14)),
          Divider(
            color: Colors.white.withOpacity(0.08),
            height: 1,
            thickness: 1,
          ),
          SizedBox(height: ResponsiveHelper.h(context, 14)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: GoogleFonts.kanit(
                  color: Colors.white,
                  fontSize: ResponsiveHelper.sp(context, 20),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                _formatCurrency(total),
                style: GoogleFonts.kanit(
                  color: Colors.white,
                  fontSize: ResponsiveHelper.sp(context, 22),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value) {
        return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.kanit(
            color: Colors.white.withOpacity(0.55),
            fontSize: ResponsiveHelper.sp(context, 14),
            fontWeight: FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.kanit(
            color: Colors.white,
            fontSize: ResponsiveHelper.sp(context, 14),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String _formatCurrency(double amount) {
    if (amount == 0) return '0đ';
    String formatted = amount.toStringAsFixed(0);
    // Add dots for thousands separator
    String result = '';
    int count = 0;
    for (int i = formatted.length - 1; i >= 0; i--) {
      result = formatted[i] + result;
      count++;
      if (count == 3 && i != 0) {
        result = '.$result';
        count = 0;
      }
    }
    return '$resultđ';
  }

  // ─── Voucher Section ─────────────────────────────────────
  Widget _buildVoucherSection() {
        return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Voucher Header
        Padding(
          padding:
              EdgeInsets.symmetric(horizontal: ResponsiveHelper.horizontalPadding(context)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'VOUCHER',
                style: GoogleFonts.kanit(
                  color: Colors.white,
                  fontSize: ResponsiveHelper.sp(context, 13),
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.5,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ResponsiveHelper.w(context, 14),
                  vertical: ResponsiveHelper.h(context, 6),
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_offer_outlined,
                      color: Colors.white.withOpacity(0.6),
                      size: ResponsiveHelper.w(context, 14),
                    ),
                    SizedBox(width: ResponsiveHelper.w(context, 6)),
                    Text(
                      'Gif code',
                      style: GoogleFonts.kanit(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: ResponsiveHelper.sp(context, 12),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: ResponsiveHelper.h(context, 14)),

        // Voucher Cards
        SizedBox(
          height: ResponsiveHelper.h(context, 200),
          child: PageView.builder(
            controller: _voucherController,
            padEnds: false,
            onPageChanged: (index) {
              setState(() => _currentVoucherPage = index);
            },
            itemCount: _vouchers.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                    left: index == 0 ? ResponsiveHelper.horizontalPadding(context) : 8,
                    right: 8),
                child: _buildVoucherCard(_vouchers[index]),
              );
            },
          ),
        ),
        SizedBox(height: ResponsiveHelper.h(context, 14)),

        // Page Indicator Dots
        Padding(
          padding:
              EdgeInsets.symmetric(horizontal: ResponsiveHelper.horizontalPadding(context)),
          child: Row(
            children: List.generate(
              _vouchers.length,
              (index) => Container(
                margin: EdgeInsets.only(right: ResponsiveHelper.w(context, 6)),
                width: index == _currentVoucherPage ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: index == _currentVoucherPage
                      ? Colors.white
                      : Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVoucherCard(Map<String, String> voucher) {
        return Container(
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 16)),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2A2D35), Color(0xFF1E2128)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.06), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            voucher['title']!,
            style: GoogleFonts.kanit(
              color: const Color(0xFFF6B027),
              fontSize: ResponsiveHelper.sp(context, 16),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ResponsiveHelper.h(context, 10)),
          Text(
            voucher['desc']!,
            style: GoogleFonts.kanit(
              color: const Color(0xFFCACBCE),
              fontSize: ResponsiveHelper.sp(context, 14),
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: ResponsiveHelper.h(context, 3)),
          Text(
            voucher['expiry']!,
            style: GoogleFonts.kanit(
              color: const Color(0xFFCACBCE),
              fontSize: ResponsiveHelper.sp(context, 14),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Checkout Button ─────────────────────────────────────
  Widget _buildCheckoutButton(BuildContext context) {
        return Padding(
      padding: EdgeInsets.fromLTRB(
          ResponsiveHelper.horizontalPadding(context), 10, ResponsiveHelper.horizontalPadding(context), 20),
      child: CustomButton(
        text: 'Checkout',
        onPressed: () {
          double pricePerSeat = 120000;
          double total = widget.selectedSeats.length * pricePerSeat;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CheckoutScreen(
                totalAmount: total,
                selectedSeats: widget.selectedSeats,
                movie: widget.movie,
                date: widget.date,
                time: widget.time,
              ),
            ),
          );
        },
      ),
    );
  }
}
