import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:oravco_skilltest/features/home/presentation/screens/home_screen.dart';
import 'package:oravco_skilltest/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:oravco_skilltest/features/profile/presentation/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const FavoritesScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBody: true, // Allows body to scroll behind the floating nav bar
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: ClipPath(
          clipper: _CapsuleClipper(radius: 32.0),
          child: CurvedNavigationBar(
            index: _selectedIndex,
            height: 65.0, // Restored balanced height
            items: <Widget>[
              Icon(
                Icons.home_rounded,
                size: 30,
                color: _selectedIndex == 0 ? Colors.white : Colors.grey.shade600,
              ),
              Icon(
                Icons.favorite_border,
                size: 30,
                color: _selectedIndex == 1 ? Colors.white : Colors.grey.shade600,
              ),
              Icon(
                Icons.person_outline_rounded,
                size: 30,
                color: _selectedIndex == 2 ? Colors.white : Colors.grey.shade600,
              ),
            ],
            color: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFE0E5EC),
            buttonBackgroundColor: Colors.blue.shade600,
            backgroundColor: Colors.transparent, // Important for floating look
            animationCurve: Curves.easeInOutCubic,
            animationDuration: const Duration(milliseconds: 400),
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}

/// A custom clipper that perfectly rounds the 4 corners of the capsule
/// but intentionally leaves the top-center area unclipped so the 
/// CurvedNavigationBar's projecting button doesn't get cut off.
class _CapsuleClipper extends CustomClipper<Path> {
  final double radius;

  _CapsuleClipper({required this.radius});

  @override
  Path getClip(Size size) {
    final path = Path();
    // Start at top-left, after the corner
    path.moveTo(0, radius);
    // Top-left rounded corner
    path.arcToPoint(Offset(radius, 0), radius: Radius.circular(radius));
    // Go UP to allow the active button to project freely
    path.lineTo(radius, -100);
    // Go RIGHT to the other side
    path.lineTo(size.width - radius, -100);
    // Go DOWN to the top-right corner start
    path.lineTo(size.width - radius, 0);
    // Top-right rounded corner
    path.arcToPoint(Offset(size.width, radius), radius: Radius.circular(radius));
    // Bottom-right rounded corner
    path.lineTo(size.width, size.height - radius);
    path.arcToPoint(Offset(size.width - radius, size.height), radius: Radius.circular(radius));
    // Bottom-left rounded corner
    path.lineTo(radius, size.height);
    path.arcToPoint(Offset(0, size.height - radius), radius: Radius.circular(radius));
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
