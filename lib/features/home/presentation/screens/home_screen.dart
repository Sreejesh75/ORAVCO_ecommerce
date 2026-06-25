import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';
import '../widgets/home_header.dart';
import '../widgets/home_banner_carousel.dart';
import '../widgets/home_section_title.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Product>> futureProducts;
  final ProductRepository _productRepository = ProductRepository();
  String selectedCategory = 'All';

  final List<String> banners = [
    'assets/svg/images/banner_1.png',
    'assets/svg/images/banner_2.png',
    'assets/svg/images/banner_3.png',
    'assets/svg/images/banner_4.png',
  ];

  @override
  void initState() {
    super.initState();
    futureProducts = _productRepository.getProducts();
  }

  String _formatCategoryName(String category) {
    if (category == "men's clothing") return "Men";
    if (category == "women's clothing") return "Women";
    if (category == "electronics") return "Electronics";
    if (category == "jewelery") return "Jewelry";
    return category;
  }

  String? _getCategoryImagePath(String category) {
    if (category == 'electronics') return 'assets/svg/images/electronics.png';
    if (category == 'jewelery') return 'assets/svg/images/jewellery.png';
    if (category == "men's clothing") return 'assets/svg/images/men.png';
    if (category == "women's clothing") return 'assets/svg/images/women.png';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: FutureBuilder<List<Product>>(
              future: futureProducts,
              builder: (context, snapshot) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const HomeHeader(),
                    const SizedBox(height: 24),
                    HomeBannerCarousel(banners: banners),
                    const SizedBox(height: 24),
                    
                    if (snapshot.connectionState == ConnectionState.waiting) ...[
                      const SizedBox(height: 90), // Placeholder for category height
                      const SizedBox(height: 24),
                      const HomeSectionTitle(title: 'All Items'),
                      const SizedBox(height: 16),
                      _buildShimmerGrid(),
                    ] else if (snapshot.hasError) ...[
                      Center(child: Text('Error: ${snapshot.error}')),
                    ] else if (!snapshot.hasData || snapshot.data!.isEmpty) ...[
                      const Center(child: Text('No products found.')),
                    ] else ...[
                      _buildCategories(snapshot.data!),
                      const SizedBox(height: 24),
                      HomeSectionTitle(
                        title: selectedCategory == 'All' 
                            ? 'All Items' 
                            : _formatCategoryName(selectedCategory),
                      ),
                      const SizedBox(height: 16),
                      _buildProductGrid(snapshot.data!),
                    ],
                    const SizedBox(height: 24),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories(List<Product> products) {
    final categories = ['All', ...products.map((p) => p.category).toSet().toList()];
    return SizedBox(
      height: 90, 
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected && category == 'All' ? Colors.blue.shade700 : Colors.white,
                      border: isSelected && category != 'All' ? Border.all(color: Colors.blue.shade700, width: 3) : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: category == 'All' 
                        ? Icon(
                            Icons.apps,
                            color: isSelected ? Colors.white : Colors.blue.shade700,
                            size: 28,
                          )
                        : ClipOval(
                            child: Image.asset(
                              _getCategoryImagePath(category)!,
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category == 'All' ? 'All' : _formatCategoryName(category),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? Colors.blue.shade900 : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4, 
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductGrid(List<Product> allProducts) {
    final filteredProducts = selectedCategory == 'All' 
        ? allProducts 
        : allProducts.where((p) => p.category == selectedCategory).toList();

    if (filteredProducts.isEmpty) {
      return const Center(child: Text('No products in this category.'));
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredProducts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        final product = filteredProducts[index];
        return ProductCard(product: product);
      },
    );
  }
}
