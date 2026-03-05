import 'package:aman_task/core/data/mock_data.dart';
import 'package:aman_task/core/widgets/product_card.dart';
import 'package:aman_task/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

const _bgMint = Color(0xFFAEE8DC);

const _recentSections = [
  _RecentSection(
    header: 'Clothes',
    items: ['Rompers', 'Baby suit', 'Summer', 'Spring', 'Sleep suit'],
  ),
];

const _productImages = [
  'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=300&q=80',
  'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=300&q=80',
  'https://images.unsplash.com/photo-1567113463300-102a7eb3cb26?w=300&q=80',
  'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=300&q=80',
  'https://images.unsplash.com/photo-1594938298603-c8148c4b4b0e?w=300&q=80',
  'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=300&q=80',
];

class _RecentSection {
  final String header;
  final List<String> items;
  const _RecentSection({required this.header, required this.items});
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<ProductModel> get _results {
    if (_query.isEmpty) return [];
    return MockData.products
        .where(
          (p) =>
              p.name.toLowerCase().contains(_query.toLowerCase()) ||
              p.category.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgMint,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildHeader(context),
            const SizedBox(height: 18),
            _buildSearchBar(),
            const SizedBox(height: 20),
            Expanded(child: _query.isEmpty ? _buildRecent() : _buildResults()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Search',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: (v) => setState(() => _query = v),
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
          decoration: InputDecoration(
            hintText: 'Search Your Shoes',
            hintStyle: GoogleFonts.poppins(fontSize: 14, color: Colors.black38),
            prefixIcon: const Icon(
              Icons.search,
              color: Colors.black45,
              size: 22,
            ),
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      Icons.close,
                      size: 18,
                      color: Colors.black45,
                    ),
                    onPressed: () {
                      _controller.clear();
                      setState(() => _query = '');
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 4,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecent() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        for (final section in _recentSections) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              section.header,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ),
          for (final item in section.items)
            _RecentItem(
              label: item,
              onTap: () {
                _controller.text = item;
                setState(() => _query = item);
              },
            ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildResults() {
    if (_results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 56, color: Colors.black38),
            const SizedBox(height: 12),
            Text(
              'No results found',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(10, 4, 10, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final product = _results[index];
        return ProductCard(
          product: product,
          imageUrl: _productImages[index % _productImages.length],
          onTap: () => context.push('${AppRoutes.productDetail}/${product.id}'),
        );
      },
    );
  }
}

class _RecentItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _RecentItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            const Icon(Icons.access_time, size: 20, color: Colors.black54),
            const SizedBox(width: 14),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
