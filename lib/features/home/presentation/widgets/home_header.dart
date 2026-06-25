import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import '../../../../core/theme/theme_cubit.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final isDark = themeMode == ThemeMode.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Row(
      children: [
        Text(
          'Shop',
          style: GoogleFonts.nunitoSans(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                if (!isDark)
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: TextField(
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: GoogleFonts.nunitoSans(
                  color: Colors.grey.shade400,
                  fontSize: 15,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                suffixIcon: Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.blue.shade600,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ThemeSwitcher(
          builder: (context) {
            return GestureDetector(
              onTap: () async {
                final themeSwitcher = ThemeSwitcher.of(context);
                themeSwitcher.changeTheme(
                  theme: isDark ? lightTheme : darkTheme,
                );
                // Wait for the animation to start before updating the Cubit
                // to prevent instantaneous UI rebuilding that ruins the circular reveal
                Future.delayed(const Duration(milliseconds: 300), () {
                  if (context.mounted) {
                    context.read<ThemeCubit>().toggleTheme();
                  }
                });
              },
              child: Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: cardColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    if (!isDark)
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                  ],
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return RotationTransition(
                      turns: child.key == const ValueKey('sun')
                          ? Tween<double>(begin: 0.5, end: 1.0).animate(animation)
                          : Tween<double>(begin: 0.5, end: 1.0).animate(animation),
                      child: ScaleTransition(scale: animation, child: child),
                    );
                  },
                  child: isDark
                      ? const Icon(
                          Icons.nightlight_round,
                          key: ValueKey('moon'),
                          color: Colors.amber,
                          size: 22,
                        )
                      : const Icon(
                          Icons.wb_sunny_rounded,
                          key: ValueKey('sun'),
                          color: Colors.orange,
                          size: 24,
                        ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
