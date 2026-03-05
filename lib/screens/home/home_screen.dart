import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/data/mock_data.dart';
import '../../core/widgets/product_card.dart';
import '../../navigation/app_router.dart';

const _productImages = [
  'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=300&q=80',
  'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=300&q=80',
  'https://images.unsplash.com/photo-1567113463300-102a7eb3cb26?w=300&q=80',
  'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=300&q=80',
  'https://images.unsplash.com/photo-1594938298603-c8148c4b4b0e?w=300&q=80',
  'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=300&q=80',
];

const _bannerUrls = [
  'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=700&q=80',
  'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=700&q=80',
  'https://images.unsplash.com/photo-1567113463300-102a7eb3cb26?w=700&q=80',
];

const _categories = [
  _CategoryItem(
    'Baby\nClothes',
    'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=120&q=80',
    Color(0xFFFFE0E6),
  ),
  _CategoryItem(
    'Baby\nCream',
    'https://images.unsplash.com/photo-1556228578-0d85b1a4d571?w=120&q=80',
    Color(0xFFE8F5E9),
  ),
  _CategoryItem(
    'Baby\nShoes',
    'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=120&q=80',
    Color(0xFFE3F2FD),
  ),
  _CategoryItem(
    'Mom\nClothes',
    'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=120&q=80',
    Color(0xFFFCE4EC),
  ),
];

const _brands = ['Valentine', 'CTRES', 'STEREO', 'OTTER', 'CTRES'];

const _editorialUrl =
    'https://images.unsplash.com/photo-1591405351990-4726e331f141?w=800&q=80';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onViewCategories;

  const HomeScreen({super.key, this.onViewCategories});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pageCtrl = PageController();
  int _bannerPage = 0;

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildAppBar(context),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBanner(),
                  _buildCategories(),
                  _buildSectionHeader('Featured Products'),
                  _buildProductGrid(MockData.products.take(4).toList()),
                  _buildEditorialBanner(),
                  _buildSectionHeader('Brands'),
                  _buildBrands(),
                  _buildSectionHeader('Featured Products'),
                  _buildProductGrid(
                    MockData.products.reversed.take(4).toList(),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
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

  Widget _buildBanner() {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _pageCtrl,
            itemCount: _bannerUrls.length,
            onPageChanged: (i) => setState(() => _bannerPage = i),
            itemBuilder: (context, i) => _NetImg(
              url: _bannerUrls[i],
              fit: BoxFit.cover,
              fallbackColor: const Color(0xFFFFCDD2),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_bannerUrls.length, (i) {
            final active = i == _bannerPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: active ? 20 : 7,
              height: 7,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: active ? AppColors.primary : const Color(0xFFCCCCCC),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
        const SizedBox(height: 6),
      ],
    );
  }

  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 6, 0, 0),
      child: Column(
        children: [
          _buildSectionHeader('Catergories', onSeeAll: widget.onViewCategories),
          const SizedBox(height: 12),
          SizedBox(
            height: 96,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, i) {
                final cat = _categories[i];
                return Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: cat.bg,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: _NetImg(
                            url: cat.imageUrl,
                            fit: BoxFit.cover,
                            fallbackColor: cat.bg,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cat.label,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF1A2A2A),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {VoidCallback? onSeeAll}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          color: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          child: Row(
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              if (onSeeAll != null) ...[
                const Spacer(),
                GestureDetector(
                  onTap: onSeeAll,
                  child: Text(
                    'See all',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProductGrid(List<ProductModel> products) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, i) => ProductCard(
          product: products[i],
          imageUrl: _productImages[i % _productImages.length],
          onTap: () =>
              context.push('${AppRoutes.productDetail}/${products[i].id}'),
        ),
      ),
    );
  }

  Widget _buildEditorialBanner() {
    return SizedBox(
      height: 160,
      width: double.infinity,
      child: _NetImg(
        url: _editorialUrl,
        fit: BoxFit.cover,
        fallbackColor: const Color(0xFFE8D5C0),
      ),
    );
  }

  Widget _buildBrands() {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        scrollDirection: Axis.horizontal,
        itemCount: _brands.length,
        itemBuilder: (context, i) => Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFF1A2A2A),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                _brands[i].substring(0, 1),
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class _CategoryItem {
  final String label;
  final String imageUrl;
  final Color bg;

  const _CategoryItem(this.label, this.imageUrl, this.bg);
}

// ─── Lightweight network image with loading + error fallback ─────────────────

class _NetImg extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final Color fallbackColor;

  const _NetImg({
    required this.url,
    required this.fit,
    required this.fallbackColor,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: fallbackColor.withValues(alpha: 0.4),
          child: const Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: AppColors.primary),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stack) => Container(
        color: fallbackColor.withValues(alpha: 0.35),
        child: const Center(
          child: Icon(Icons.image_outlined, color: AppColors.textLight),
        ),
      ),
    );
  }
}
