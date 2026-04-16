import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/screens/ticket_detail_screen.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> _allTickets = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadTickets();
  }

  Future<void> _loadTickets() async {
    setState(() => _isLoading = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final String? ticketsJson = prefs.getString(
        'movie_ticket_app_booked_tickets',
      );
      if (ticketsJson != null) {
        final List<dynamic> decoded = jsonDecode(ticketsJson);
        setState(() {
          _allTickets = decoded
              .map((item) => Map<String, dynamic>.from(item))
              .toList();
        });
      }
    } catch (e) {
      debugPrint('Error loading tickets: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
              children: [
                SizedBox(height: ResponsiveHelper.h(context, 20)),
                // Title
                Text(
                  'My Tickets',
                  style: GoogleFonts.kanit(
                    color: Colors.white,
                    fontSize: ResponsiveHelper.sp(context, 24),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ResponsiveHelper.h(context, 24)),

                // Tabs
                _buildTabBar(),
                SizedBox(height: ResponsiveHelper.h(context, 24)),

                // Tab View
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildTicketList(isPast: false),
                      _buildTicketList(isPast: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
        return Container(
      margin: EdgeInsets.symmetric(horizontal: ResponsiveHelper.horizontalPadding(context) + 4),
      height: ResponsiveHelper.h(context, 48),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(24),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xFFF6B027), Color(0xFFD4901E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.white.withOpacity(0.6),
        labelStyle: GoogleFonts.kanit(
          fontSize: ResponsiveHelper.sp(context, 15),
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.kanit(
          fontSize: ResponsiveHelper.sp(context, 15),
          fontWeight: FontWeight.w400,
        ),
        tabs: const [
          Tab(text: 'Current'),
          Tab(text: 'Past'),
        ],
      ),
    );
  }

  Widget _buildTicketList({required bool isPast}) {
        // Basic categorization logic
    List<Map<String, dynamic>> tickets = isPast ? [] : _allTickets;

    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFF6B027)),
      );
    }

    if (tickets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.confirmation_num_outlined,
              color: Colors.white.withOpacity(0.2),
              size: ResponsiveHelper.w(context, 64),
            ),
            SizedBox(height: ResponsiveHelper.h(context, 16)),
            Text(
              isPast ? 'No past tickets' : 'No current tickets',
              style: GoogleFonts.kanit(
                color: Colors.white.withOpacity(0.4),
                fontSize: ResponsiveHelper.sp(context, 16),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.fromLTRB(
          ResponsiveHelper.horizontalPadding(context) + 4, 0,
          ResponsiveHelper.horizontalPadding(context) + 4, 100),
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        return _buildTicketCard(tickets[index]);
      },
    );
  }

  Widget _buildTicketCard(Map<String, dynamic> ticketData) {
        final movie = Movie.fromJson(ticketData['movie']);
    final date = ticketData['date'] as String;
    final time = ticketData['time'] as String;
    final seats = List<String>.from(ticketData['selectedSeats']);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TicketDetailScreen(
              movie: movie,
              selectedSeats: seats,
              date: date,
              time: time,
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: ResponsiveHelper.h(context, 20)),
        padding: EdgeInsets.all(ResponsiveHelper.w(context, 16)),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2128).withOpacity(0.85),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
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
                width: ResponsiveHelper.w(context, 85),
                height: ResponsiveHelper.h(context, 115),
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: ResponsiveHelper.w(context, 16)),
            // Movie Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: GoogleFonts.kanit(
                      color: Colors.white,
                      fontSize: ResponsiveHelper.sp(context, 17),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 6)),
                  // Rating and Subtitle tags
                  Row(
                    children: [
                      _buildTag('16+'),
                      SizedBox(width: ResponsiveHelper.w(context, 6)),
                      _buildTag('ENG'),
                    ],
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 10)),
                  // Date & Time
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        color: const Color(0xFFF6B027),
                        size: ResponsiveHelper.w(context, 14),
                      ),
                      SizedBox(width: ResponsiveHelper.w(context, 4)),
                      Flexible(
                        child: Text(
                          date,
                          style: GoogleFonts.kanit(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: ResponsiveHelper.sp(context, 13),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: ResponsiveHelper.w(context, 12)),
                      Icon(
                        Icons.access_time_outlined,
                        color: const Color(0xFFF6B027),
                        size: ResponsiveHelper.w(context, 14),
                      ),
                      SizedBox(width: ResponsiveHelper.w(context, 4)),
                      Text(
                        time,
                        style: GoogleFonts.kanit(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: ResponsiveHelper.sp(context, 13),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 6)),
                  // Seats
                  Row(
                    children: [
                      Icon(
                        Icons.event_seat_outlined,
                        color: const Color(0xFFF6B027),
                        size: ResponsiveHelper.w(context, 14),
                      ),
                      SizedBox(width: ResponsiveHelper.w(context, 4)),
                      Flexible(
                        child: Text(
                          'Seats: ${seats.join(', ')}',
                          style: GoogleFonts.kanit(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: ResponsiveHelper.sp(context, 13),
                          ),
                          overflow: TextOverflow.ellipsis,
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

  Widget _buildTag(String label) {
        return Container(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.w(context, 6), vertical: 1),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: GoogleFonts.kanit(
          color: Colors.white.withOpacity(0.8),
          fontSize: ResponsiveHelper.sp(context, 10),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
