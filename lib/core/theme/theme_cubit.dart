import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final lightTheme = ThemeData.light().copyWith(
  primaryColor: const Color(0xFF0D6EFD),
  scaffoldBackgroundColor: const Color(0xFFF8F9FA),
  brightness: Brightness.light,
);

final darkTheme = ThemeData.dark().copyWith(
  primaryColor: const Color(0xFF0D6EFD),
  scaffoldBackgroundColor: const Color(0xFF121212),
  brightness: Brightness.dark,
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF121212),
    iconTheme: IconThemeData(color: Colors.white),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF1E1E1E),
    unselectedItemColor: Colors.grey,
    selectedItemColor: Color(0xFF0D6EFD),
  ),
  cardColor: const Color(0xFF1E1E1E),
);

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  void toggleTheme() {
    emit(state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
  }
}
