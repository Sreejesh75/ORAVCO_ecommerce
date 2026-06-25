import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/screens/auth_wrapper.dart';
import 'features/favorites/data/repositories/favorites_repository.dart';
import 'features/favorites/presentation/bloc/favorites_bloc.dart';
import 'features/favorites/presentation/bloc/favorites_event.dart';

import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'core/theme/theme_cubit.dart';
import 'features/auth/presentation/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('authBox');
  await Hive.openBox('favoritesBox'); 

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(
          create: (_) => FavoritesBloc(FavoritesRepository())..add(LoadFavorites()),
        ),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return ThemeProvider(
            initTheme: themeMode == ThemeMode.dark ? darkTheme : lightTheme,
            builder: (context, myTheme) {
              return MaterialApp(
                title: 'Shoppe E-Commerce',
                debugShowCheckedModeBanner: false,
                theme: myTheme,
                home: const SplashScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
