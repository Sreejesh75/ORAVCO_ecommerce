import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/favorites_bloc.dart';
import '../bloc/favorites_state.dart';
import '../../../home/presentation/widgets/product_card.dart';
import '../../../home/presentation/widgets/home_section_title.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const HomeSectionTitle(title: 'My Favorites'),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<FavoritesBloc, FavoritesState>(
                  builder: (context, state) {
                    if (state is FavoritesLoaded) {
                      final favorites = state.favorites;
                      if (favorites.isEmpty) {
                        return Center(
                          child: Text(
                            'No favorites yet!',
                            style: GoogleFonts.nunitoSans(
                              fontSize: 18,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        );
                      }
                      
                      return GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 100),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: favorites.length,
                        itemBuilder: (context, index) {
                          return ProductCard(product: favorites[index]);
                        },
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
