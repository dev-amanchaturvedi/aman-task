import 'package:aman_task/core/constants/app_colors.dart';
import 'package:aman_task/core/data/mock_data.dart';
import 'package:aman_task/core/widgets/product_card.dart';
import 'package:aman_task/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

const _productImages = [
  'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=300&q=80',
  'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=300&q=80',
  'https://images.unsplash.com/photo-1567113463300-102a7eb3cb26?w=300&q=80',
  'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=300&q=80',
  'https://images.unsplash.com/photo-1594938298603-c8148c4b4b0e?w=300&q=80',
  'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=300&q=80',
];

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  late List<ProductModel> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(MockData.products);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildAppBar(),
          Expanded(
            child: _items.isEmpty
                ? _buildEmpty()
                : GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemCount: _items.length,
                    itemBuilder: (context, i) => ProductCard(
                      product: _items[i],
                      imageUrl: _productImages[i % _productImages.length],
                      onTap: () => context.push(
                        '${AppRoutes.productDetail}/${_items[i].id}',
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: AppColors.primary,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Row(
            children: [
              Text(
                'Baby Clothes',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => context.push(AppRoutes.cart),
                child: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 18),
              GestureDetector(
                onTap: () => context.push(AppRoutes.search),
                child: const Icon(Icons.search, color: Colors.white, size: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 72,
            color: AppColors.primary.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'No favourites yet',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Items you love will appear here',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textMedium,
            ),
          ),
        ],
      ),
    );
  }
}
