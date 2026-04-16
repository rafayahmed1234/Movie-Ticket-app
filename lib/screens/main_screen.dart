import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movie_ticket_app/screens/favorite_screen.dart';
import 'package:movie_ticket_app/screens/home_screen.dart';
import 'package:movie_ticket_app/screens/notification_screen.dart';
import 'package:movie_ticket_app/screens/search_screen.dart';
import 'package:movie_ticket_app/screens/ticket_screen.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const TicketScreen();
      case 2:
        return const SearchScreen();
      case 3:
        return const FavoriteScreen(); // Reconstructs on selection
      case 4:
        return const NotificationScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isWideScreen =
        ResponsiveHelper.isTablet(context) || ResponsiveHelper.isDesktop(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0F12),
      extendBody: true,
      body: isWideScreen
          ? _buildWideLayout()
          : _buildMobileLayout(),
      bottomNavigationBar: isWideScreen ? null : _buildBottomNav(),
    );
  }

  /// Mobile layout: full-width content with bottom nav
  Widget _buildMobileLayout() {
    return _getScreen(_currentIndex);
  }

  /// Tablet/Web layout: centered content with max width
  Widget _buildWideLayout() {
    return Row(
      children: [
        // Side navigation rail for tablet/web
        NavigationRail(
          backgroundColor: const Color(0xFF15181D),
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) =>
              setState(() => _currentIndex = index),
          labelType: NavigationRailLabelType.all,
          selectedIconTheme: const IconThemeData(color: Color(0xFFF6B027)),
          unselectedIconTheme: const IconThemeData(color: Color(0xFF95989D)),

          indicatorColor: const Color(0xFFF6B027).withValues(alpha: 0.15),
          destinations: const [
            NavigationRailDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: Text('Home'),
            ),
            NavigationRailDestination(
              icon: Icon(CupertinoIcons.ticket),
              selectedIcon: Icon(CupertinoIcons.ticket_fill),
              label: Text('Tickets'),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.search),
              selectedIcon: Icon(Icons.search),
              label: Text('Search'),
            ),
            NavigationRailDestination(
              icon: Icon(CupertinoIcons.heart),
              selectedIcon: Icon(CupertinoIcons.heart_fill),
              label: Text('Wishlist'),
            ),
            NavigationRailDestination(
              icon: Icon(CupertinoIcons.bell),
              selectedIcon: Icon(CupertinoIcons.bell_fill),
              label: Text('Alerts'),
            ),
          ],
        ),
        // Vertical divider
        Container(width: 1, color: Colors.white.withValues(alpha: 0.05)),
        // Content area – centered with max width
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: ResponsiveHelper.maxContentWidth(context),
              ),
              child: _getScreen(_currentIndex),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: SizedBox(
        height: 80,
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: Color(0xFF21242C),
          selectedItemColor: Colors.white,
          unselectedItemColor: Color(0xFF95989D),
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedFontSize: 0,
          unselectedFontSize: 0,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.ticket),
              label: '',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.heart),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.bell),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}
