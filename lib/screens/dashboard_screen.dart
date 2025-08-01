import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scf/screens/announcements_screen.dart';
import 'package:scf/screens/dashboradcontect.dart';
import 'package:scf/screens/leaderboard_screen.dart';

import '../../core/constants/colors.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    DashboardContent(),
    LeaderboardScreen(),
    AnnouncementsScreen(),
    Center(child: Text('🎁 Bonus Content Coming Soon!')),
  ];

  final List<String> _titles = [
    'Dashboard',
    'Leaderboard',
    'Announcements',
    'Bonus',
  ];

  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          _titles[_selectedIndex],
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: size.width * 0.045,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _screens,
      ),
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: const [
          Icons.dashboard,
          Icons.leaderboard,
          Icons.campaign,
          Icons.card_giftcard,
        ],
        activeIndex: _selectedIndex,
        gapLocation: GapLocation.none,
        activeColor: AppColors.primary,
        inactiveColor: AppColors.textSecondary,
        onTap: _onTabTapped,
        iconSize: size.width * 0.07,
        backgroundColor: Colors.white,
        notchSmoothness: NotchSmoothness.defaultEdge,
      ),
    );
  }
}
