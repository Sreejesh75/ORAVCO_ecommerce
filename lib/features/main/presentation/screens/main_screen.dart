import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oravco_skilltest/features/home/presentation/screens/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const Center(child: Text('Favorites Screen')),
    const Center(child: Text('Profile Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Allows body to scroll behind the floating nav bar
      body: _screens[_selectedIndex],
      
      // Elevated Favorite button sitting in the curve
      floatingActionButton: FloatingActionButton(
        backgroundColor: _selectedIndex == 1 ? Colors.blue.shade700 : Colors.blue.shade600,
        elevation: _selectedIndex == 1 ? 8 : 4,
        shape: const CircleBorder(),
        onPressed: () {
          setState(() {
            _selectedIndex = 1;
          });
        },
        child: const Icon(
          Icons.favorite_border,
          color: Colors.white,
          size: 28,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.15),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BottomAppBar(
            shape: const CustomNotchedShape(CircularNotchedRectangle(), 24.0),
            notchMargin: 8, // Creates the gap around the FAB, reduced slightly
            color: Colors.white,
            elevation: 0,
            clipBehavior: Clip.antiAlias,
            child: SizedBox(
              height: 65, // Reduced from 75 for a sleeker bar
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildNavItem(
                      icon: Icons.home_rounded,
                      label: 'Home',
                      index: 0,
                    ),
                  ),
                  const SizedBox(width: 60), // Space for the center notch
                  Expanded(
                    child: _buildNavItem(
                      icon: Icons.person_outline_rounded,
                      label: 'Profile',
                      index: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required int index}) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), // Reduced from 6 to 4
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue.shade50 : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.blue.shade600 : Colors.grey.shade400,
                size: 24,
              ),
              if (isSelected) ...[
                const SizedBox(height: 2),
                Text(
                  label,
                  style: GoogleFonts.nunitoSans(
                    color: Colors.blue.shade600,
                    fontSize: 11, // Reduced from 12 to 11
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}

/// A custom NotchedShape that corrects the guest bounding box offset
/// when the BottomAppBar is placed inside a Container with horizontal margins.
class CustomNotchedShape extends NotchedShape {
  final NotchedShape shape;
  final double offsetX;

  const CustomNotchedShape(this.shape, this.offsetX);

  @override
  Path getOuterPath(Rect host, Rect? guest) {
    if (guest != null) {
      // Shift the guest (FAB) rect left by the margin offset 
      // so it correctly aligns within the BottomAppBar's local coordinate system.
      guest = guest.shift(Offset(-offsetX, 0));
    }
    return shape.getOuterPath(host, guest);
  }
}
