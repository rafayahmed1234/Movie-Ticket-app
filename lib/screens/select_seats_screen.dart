import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/screens/summary_screen.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class SelectSeatsScreen extends StatefulWidget {
  final Movie movie;
  const SelectSeatsScreen({super.key, required this.movie});

  @override
  State<SelectSeatsScreen> createState() => _SelectSeatsScreenState();
}

class _SelectSeatsScreenState extends State<SelectSeatsScreen> {
  final Set<String> _selectedSeats = {'D3', 'D4'};
  final Set<String> _reservedSeats = {
    'A1',
    'A2',
    'A3',
    'A4',
    'A5',
    'A6',
    'B1',
    'B2',
    'B3',
    'B4',
    'C1',
    'C2',
    'C3',
    'C4',
    'D1',
    'D2',
    'D5',
    'D6',
    'E5',
    'E6',
  };

  int _selectedDateIndex = 1; // Tue 21-03
  int _selectedTimeIndex = 2; // 12:00

  final List<Map<String, String>> _dates = [
    {'day': 'Mon', 'date': '20-03'},
    {'day': 'Tue', 'date': '21-03'},
    {'day': 'Wed', 'date': '22-03'},
    {'day': 'Thu', 'date': '23-03'},
    {'day': 'Fri', 'date': '24-03'},
  ];

  final List<String> _times = ['08:00', '10:00', '12:00', '14:00', '16:00'];

  @override
  Widget build(BuildContext context) {
    final hPad = ResponsiveHelper.horizontalPadding(context);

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  _buildHeader(context),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Location Section
                            _buildLocationSection(),
                            SizedBox(height: ResponsiveHelper.h(context, 25)),

                            // Date Section
                            _buildSectionTitle('Date'),
                            SizedBox(height: ResponsiveHelper.h(context, 15)),
                            _buildMonthSelector(),
                            SizedBox(height: ResponsiveHelper.h(context, 15)),
                            _buildDateSelector(),
                            SizedBox(height: ResponsiveHelper.h(context, 25)),

                            // Time Section
                            _buildSectionTitle('Time'),
                            SizedBox(height: ResponsiveHelper.h(context, 15)),
                            _buildTimeSelector(),
                            SizedBox(height: ResponsiveHelper.h(context, 30)),

                            // Seats Container
                            _buildSeatsCard(),

                            SizedBox(height: ResponsiveHelper.h(context, 30)),

                            // Bottom Summary
                            _buildBottomSummary(),

                            SizedBox(height: ResponsiveHelper.h(context, 20)),

                            // Book Now Button
                            CustomButton(
                              text: 'Book Now',
                              onPressed: () {
                                if (_selectedSeats.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Please select at least one seat',
                                      ),
                                    ),
                                  );
                                  return;
                                }
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SummaryScreen(
                                      movie: widget.movie,
                                      selectedSeats: _selectedSeats.toList(),
                                      date:
                                          '${_dates[_selectedDateIndex]['day']} ${_dates[_selectedDateIndex]['date']}',
                                      time: _times[_selectedTimeIndex],
                                    ),
                                  ),
                                );
                              },
                            ),

                            SizedBox(height: ResponsiveHelper.h(context, 30)),
                          ],
                        ),
                      ),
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

  Widget _buildHeader(BuildContext context) {
    final hPad = ResponsiveHelper.horizontalPadding(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: hPad,
        vertical: ResponsiveHelper.h(context, 15),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: ResponsiveHelper.w(context, 45),
                width: ResponsiveHelper.w(context, 45),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: ResponsiveHelper.w(context, 20),
                ),
              ),
            ),
          ),
          Text(
            'Select Seats',
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 24),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                'CGV Pearl Plaza',
                style: GoogleFonts.kanit(
                  color: Colors.white,
                  fontSize: ResponsiveHelper.sp(context, 20),
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              'Change',
              style: GoogleFonts.kanit(
                color: Colors.white,
                fontSize: ResponsiveHelper.sp(context, 14),
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        SizedBox(height: ResponsiveHelper.h(context, 5)),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: Color(0xFF95989D),
              size: ResponsiveHelper.w(context, 16),
            ),
            SizedBox(width: ResponsiveHelper.w(context, 5)),
            Flexible(
              child: Text(
                '651A Dien Bien Phu, Thu Duc City',
                style: GoogleFonts.kanit(
                  color: Color(0xFF95989D),
                  fontSize: ResponsiveHelper.sp(context, 14),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.kanit(
        color: Colors.white,
        fontSize: ResponsiveHelper.sp(context, 18),
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildMonthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.arrow_back_ios,
          color: Colors.white.withOpacity(0.5),
          size: ResponsiveHelper.w(context, 14),
        ),
        SizedBox(width: ResponsiveHelper.w(context, 15)),
        Text(
          'May 2023',
          style: GoogleFonts.kanit(
            color: Colors.white,
            fontSize: ResponsiveHelper.sp(context, 16),
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(width: ResponsiveHelper.w(context, 15)),
        Icon(
          Icons.arrow_forward_ios,
          color: Colors.white.withOpacity(0.5),
          size: ResponsiveHelper.w(context, 14),
        ),
      ],
    );
  }

  Widget _buildDateSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_dates.length, (index) {
          bool isSelected = _selectedDateIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedDateIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.only(right: ResponsiveHelper.w(context, 12)),
              width: ResponsiveHelper.w(context, 75),
              padding: EdgeInsets.symmetric(
                vertical: ResponsiveHelper.h(context, 12),
              ),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xFFF6B027), Color(0xFFB27600)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isSelected ? null : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    _dates[index]['day']!,
                    style: GoogleFonts.kanit(
                      color: isSelected ? Colors.black : Colors.white,
                      fontSize: ResponsiveHelper.sp(context, 16),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    _dates[index]['date']!,
                    style: GoogleFonts.kanit(
                      color: isSelected
                          ? Colors.black
                          : Colors.white.withOpacity(0.5),
                      fontSize: ResponsiveHelper.sp(context, 13),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTimeSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_times.length, (index) {
          bool isSelected = _selectedTimeIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedTimeIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.only(right: ResponsiveHelper.w(context, 12)),
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.w(context, 20),
                vertical: ResponsiveHelper.h(context, 12),
              ),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xFFF6B027), Color(0xFFB27600)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isSelected ? null : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _times[index],
                style: GoogleFonts.kanit(
                  color: isSelected ? Colors.black : Colors.white,
                  fontSize: ResponsiveHelper.sp(context, 16),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSeatsCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 20)),
      decoration: BoxDecoration(
        color: const Color(0xFF23262D),
        borderRadius: BorderRadius.circular(ResponsiveHelper.w(context, 25)),
      ),
      child: Column(
        children: [
          // Movie Banner
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(ResponsiveHelper.w(context, 20)),
              topRight: Radius.circular(ResponsiveHelper.w(context, 20)),
              bottomLeft: Radius.circular(ResponsiveHelper.w(context, 50)),
              bottomRight: Radius.circular(ResponsiveHelper.w(context, 50)),
            ),
            child: Image.asset(
              widget.movie.posterImage.contains('assets')
                  ? widget.movie.posterImage
                  : 'assets/images/${widget.movie.posterImage}',
              height: ResponsiveHelper.h(context, 130),
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: ResponsiveHelper.h(context, 30)),

          // Seat Grid — responsive
          _buildSeatGrid(),

          SizedBox(height: ResponsiveHelper.h(context, 30)),
          const Divider(color: Colors.white24),
          SizedBox(height: ResponsiveHelper.h(context, 20)),

          // Legend
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildSeatGrid() {
    final List<int> rowConfig = [6, 8, 8, 8, 6];
    final List<String> rowLabels = ['A', 'B', 'C', 'D', 'E'];
    final seatSize = ResponsiveHelper.seatIconSize(context);
    final seatPadding = ResponsiveHelper.seatHorizontalPadding(context);

    return Column(
      children: List.generate(rowConfig.length, (rowIndex) {
        return Padding(
          padding: EdgeInsets.only(bottom: ResponsiveHelper.h(context, 12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(rowConfig[rowIndex], (colIndex) {
              String seatId = '${rowLabels[rowIndex]}${colIndex + 1}';
              bool isReserved = _reservedSeats.contains(seatId);
              bool isSelected = _selectedSeats.contains(seatId);

              return GestureDetector(
                onTap: () {
                  if (!isReserved) {
                    setState(() {
                      if (isSelected) {
                        _selectedSeats.remove(seatId);
                      } else {
                        _selectedSeats.add(seatId);
                      }
                    });
                  }
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: seatPadding),
                  child: Icon(
                    Icons.event_seat,
                    size: seatSize,
                    color: isReserved
                        ? Colors.white
                        : isSelected
                        ? const Color(0xFFF7A911)
                        : const Color(0xFF3B3F46),
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }

  Widget _buildLegend() {
    return Wrap(
      spacing: ResponsiveHelper.w(context, 20),
      runSpacing: ResponsiveHelper.h(context, 8),
      alignment: WrapAlignment.center,
      children: [
        _buildLegendItem(Colors.white, 'Reserved'),
        _buildLegendItem(const Color(0xFF3B3F46), 'Available'),
        _buildLegendItem(const Color(0xFFF7A911), 'Selected'),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: ResponsiveHelper.w(context, 14),
          height: ResponsiveHelper.w(context, 14),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(width: ResponsiveHelper.w(context, 8)),
        Text(
          label,
          style: GoogleFonts.kanit(
            color: Colors.white.withOpacity(0.6),
            fontSize: ResponsiveHelper.sp(context, 13),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSummary() {
    return Center(
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.kanit(fontSize: ResponsiveHelper.sp(context, 18)),
          children: [
            TextSpan(
              text: '240.000đ ',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: 'for ${_selectedSeats.length} tickets',
              style: TextStyle(color: Colors.white.withOpacity(0.6)),
            ),
          ],
        ),
      ),
    );
  }
}
