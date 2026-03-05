import 'package:aman_task/core/constants/app_colors.dart';
import 'package:aman_task/core/data/mock_data.dart';
import 'package:aman_task/core/widgets/product_card.dart';
import 'package:aman_task/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

const _itemImages = [
  'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=300&q=80',
  'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=300&q=80',
  'https://images.unsplash.com/photo-1567113463300-102a7eb3cb26?w=300&q=80',
];

const _similarImages = [
  'https://images.unsplash.com/photo-1594938298603-c8148c4b4b0e?w=300&q=80',
  'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=300&q=80',
];

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late List<CartItemModel> _items;

  @override
  void initState() {
    super.initState();
    _items = [
      CartItemModel(
        product: MockData.products[0],
        quantity: 1,
        selectedSize: '6M',
      ),
      CartItemModel(
        product: MockData.products[1],
        quantity: 1,
        selectedSize: '3M',
      ),
      CartItemModel(
        product: MockData.products[2],
        quantity: 1,
        selectedSize: '9M',
      ),
    ];
  }

  double get _total =>
      _items.fold(0.0, (s, i) => s + i.product.price * 10 * i.quantity);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          _buildAppBar(context),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ..._buildItemsList(),
                  const SizedBox(height: 16),
                  _buildYouMayAlsoLike(context),
                  const SizedBox(height: 16),
                  _buildTotalRow(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          _buildCheckoutBar(context),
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Baby Clothes',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
                size: 24,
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

  List<Widget> _buildItemsList() {
    return List.generate(_items.length, (i) {
      final item = _items[i];
      return _CartItemCard(
        item: item,
        imageUrl: _itemImages[i % _itemImages.length],
        onRemove: () => setState(() => _items.removeAt(i)),
        onQtyChanged: (qty) => setState(() {
          if (qty < 1) {
            _items.removeAt(i);
          } else {
            _items[i].quantity = qty;
          }
        }),
      );
    });
  }

  Widget _buildYouMayAlsoLike(BuildContext context) {
    final similar = MockData.products.take(2).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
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
                  padding: EdgeInsets.only(right: i == 0 ? 10 : 0),
                  child: ProductCard(
                    product: p,
                    imageUrl: _similarImages[i % _similarImages.length],
                    onTap: () =>
                        context.push('${AppRoutes.productDetail}/${p.id}'),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildTotalRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Total Cost',
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          Text(
            '${_total.toStringAsFixed(2)} KD',
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: SafeArea(
        top: false,
        child: GestureDetector(
          onTap: () => context.push(AppRoutes.addAddress),
          child: Container(
            width: double.infinity,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Text(
                'Checkout',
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
}

class _CartItemCard extends StatelessWidget {
  final CartItemModel item;
  final String imageUrl;
  final VoidCallback onRemove;
  final ValueChanged<int> onQtyChanged;

  const _CartItemCard({
    required this.item,
    required this.imageUrl,
    required this.onRemove,
    required this.onQtyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Product image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 72,
              height: 72,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, e, s) => Container(
                  color: item.product.color.withValues(alpha: 0.2),
                  child: Icon(
                    Icons.child_care,
                    size: 36,
                    color: item.product.color,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Name + price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${(item.product.price * 10).toStringAsFixed(2)} KD',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          // Close + quantity
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: onRemove,
                child: const Icon(Icons.close, size: 18, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              _QtyControl(qty: item.quantity, onChanged: onQtyChanged),
            ],
          ),
        ],
      ),
    );
  }
}

class _QtyControl extends StatelessWidget {
  final int qty;
  final ValueChanged<int> onChanged;

  const _QtyControl({required this.qty, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _QtyBtn(label: '−', onTap: () => onChanged(qty - 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            '$qty',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        _QtyBtn(label: '+', onTap: () => onChanged(qty + 1)),
      ],
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QtyBtn({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFCCCCCC)),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
