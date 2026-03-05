import 'package:aman_task/core/constants/app_colors.dart';
import 'package:aman_task/core/data/mock_data.dart';
import 'package:aman_task/core/widgets/product_card.dart';
import 'package:aman_task/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

const _thumbImages = [
  'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=300&q=80',
  'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=300&q=80',
  'https://images.unsplash.com/photo-1567113463300-102a7eb3cb26?w=300&q=80',
  'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=300&q=80',
];

const _similarImages = [
  'https://images.unsplash.com/photo-1594938298603-c8148c4b4b0e?w=300&q=80',
  'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=300&q=80',
];

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedThumb = 0;
  bool _detailsExpanded = false;
  String _selectedSize = 'Small';
  String _selectedFit = 'Sml';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppBar(context),
                  _buildMainImage(),
                  _buildThumbnails(),
                  _buildProductInfo(),
                  _buildDetailsDropdown(),
                  _buildSelectRow(
                    label: 'Small',
                    onTap: () => _pickSize(context),
                  ),
                  _buildSelectRow(
                    label: _selectedFit,
                    onTap: () => _pickFit(context),
                    isLast: true,
                  ),
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: Color(0xFFEEEEEE),
                  ),
                  const SizedBox(height: 20),
                  _buildYouMayAlsoLike(context),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          _buildAddToCartBar(context),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => context.pop(),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 20,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
            const Icon(
              Icons.shopping_cart_outlined,
              size: 24,
              color: Colors.black87,
            ),
            const SizedBox(width: 18),
            GestureDetector(
              onTap: () => context.push(AppRoutes.search),
              child: const Icon(Icons.search, size: 24, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainImage() {
    return SizedBox(
      height: 260,
      width: double.infinity,
      child: Image.network(
        _thumbImages[_selectedThumb],
        fit: BoxFit.contain,
        loadingBuilder: (_, child, progress) =>
            progress == null ? child : _imagePlaceholder(),
        errorBuilder: (context, e, s) => _imagePlaceholder(),
      ),
    );
  }

  Widget _imagePlaceholder() => Container(
    color: const Color(0xFFF5F5F5),
    child: const Icon(Icons.image_outlined, size: 64, color: Color(0xFFCCCCCC)),
  );

  Widget _buildThumbnails() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
      child: Row(
        children: List.generate(_thumbImages.length, (i) {
          final selected = i == _selectedThumb;
          return GestureDetector(
            onTap: () => setState(() => _selectedThumb = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 64,
              height: 64,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: selected ? AppColors.primary : const Color(0xFFDDDDDD),
                  width: selected ? 2 : 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: Image.network(
                  _thumbImages[i],
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, s) => Container(
                    color: const Color(0xFFF5F5F5),
                    child: const Icon(
                      Icons.image_outlined,
                      size: 24,
                      color: Color(0xFFCCCCCC),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildProductInfo() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'BEST SELLER',
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.product.name,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${(widget.product.price * 10).toStringAsFixed(3)} KD',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsDropdown() {
    return GestureDetector(
      onTap: () => setState(() => _detailsExpanded = !_detailsExpanded),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFDDDDDD)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Product Details',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  Icon(
                    _detailsExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.black54,
                    size: 22,
                  ),
                ],
              ),
            ),
            if (_detailsExpanded) ...[
              const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  widget.product.description,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.6,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSelectRow({
    required String label,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isLast ? Colors.transparent : const Color(0xFFEEEEEE),
            ),
          ),
        ),
        child: Row(
          children: [
            Text(
              'Select :',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 18,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildYouMayAlsoLike(BuildContext context) {
    final similar = MockData.products
        .where((p) => p.id != widget.product.id)
        .take(2)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          child: Text(
            'You may also like',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: List.generate(similar.length, (i) {
              final p = similar[i];
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: i < similar.length - 1 ? 10 : 0,
                  ),
                  child: ProductCard(
                    product: p,
                    imageUrl: _similarImages[i % _similarImages.length],
                    onTap: () => context.pushReplacement(
                      '${AppRoutes.productDetail}/${p.id}',
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildAddToCartBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: SafeArea(
        top: false,
        child: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${widget.product.name} added to cart!'),
                backgroundColor: AppColors.primary,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                duration: const Duration(seconds: 2),
              ),
            );
          },
          child: Container(
            width: double.infinity,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Text(
                'Add to cart',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _pickSize(BuildContext context) {
    _showPicker(
      context,
      title: 'Select Size',
      options: widget.product.sizes,
      selected: _selectedSize,
      onSelect: (v) => setState(() => _selectedSize = v),
    );
  }

  void _pickFit(BuildContext context) {
    _showPicker(
      context,
      title: 'Select Fit',
      options: const ['Sml', 'Med', 'Lrg', 'XL'],
      selected: _selectedFit,
      onSelect: (v) => setState(() => _selectedFit = v),
    );
  }

  void _showPicker(
    BuildContext context, {
    required String title,
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelect,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: options.map((o) {
                final isSel = o == selected;
                return GestureDetector(
                  onTap: () {
                    onSelect(o);
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSel ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSel
                            ? AppColors.primary
                            : const Color(0xFFDDDDDD),
                      ),
                    ),
                    child: Text(
                      o,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: isSel ? Colors.white : Colors.black87,
                        fontWeight: isSel ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
