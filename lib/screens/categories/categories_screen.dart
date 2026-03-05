import 'package:aman_task/core/constants/app_colors.dart';
import 'package:aman_task/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class _CatData {
  final String name;
  final Color bg;
  final List<_Blob> blobs;
  final bool showDot;

  const _CatData({
    required this.name,
    required this.bg,
    required this.blobs,
    this.showDot = false,
  });
}

class _Blob {
  final Color color;
  final double x; // 0..1 relative to width
  final double y; // 0..1 relative to height
  final double rx;
  final double ry;
  final double opacity;

  const _Blob(
    this.color,
    this.x,
    this.y,
    this.rx,
    this.ry, [
    this.opacity = 0.85,
  ]);
}

const _pinkFluid = Color(0xFFE91E8C);
const _purpleFluid = Color(0xFF9C27B0);
const _orangeFluid = Color(0xFFFF5722);
const _redFluid = Color(0xFFE53935);
const _blueFluid = Color(0xFF3F51B5);
const _magentaFluid = Color(0xFFAD1457);

final List<_CatData> _categories = [
  _CatData(
    name: 'Baby Girl',
    bg: const Color(0xFF12001F),
    blobs: const [
      _Blob(_purpleFluid, 0.75, 0.45, 110, 80),
      _Blob(_pinkFluid, 0.90, 0.25, 70, 55, 0.75),
      _Blob(_magentaFluid, 0.60, 0.80, 90, 50, 0.6),
      _Blob(Color(0xFFFF4081), 1.0, 0.55, 80, 60, 0.55),
      _Blob(_purpleFluid, 0.50, 0.10, 60, 40, 0.4),
    ],
  ),
  _CatData(
    name: 'Baby Boy',
    bg: const Color(0xFF0D0020),
    showDot: true,
    blobs: const [
      _Blob(_pinkFluid, 0.70, 0.50, 100, 75, 0.8),
      _Blob(Color(0xFFFF1744), 0.88, 0.20, 65, 50, 0.7),
      _Blob(_purpleFluid, 0.55, 0.85, 85, 55, 0.65),
      _Blob(_blueFluid, 1.0, 0.65, 90, 65, 0.5),
      _Blob(Color(0xFFAA00FF), 0.42, 0.05, 55, 35, 0.45),
    ],
  ),
  _CatData(
    name: 'Baby Suits',
    bg: const Color(0xFF1A0500),
    blobs: const [
      _Blob(_orangeFluid, 0.72, 0.48, 105, 78, 0.85),
      _Blob(_redFluid, 0.90, 0.22, 68, 52, 0.72),
      _Blob(_pinkFluid, 0.58, 0.82, 88, 52, 0.60),
      _Blob(Color(0xFFFF6D00), 1.0, 0.58, 82, 62, 0.55),
      _Blob(_magentaFluid, 0.45, 0.08, 58, 38, 0.40),
    ],
  ),
  _CatData(
    name: 'Baby Boy',
    bg: const Color(0xFF150010),
    showDot: true,
    blobs: const [
      _Blob(Color(0xFFFF6D00), 0.68, 0.52, 108, 76, 0.82),
      _Blob(_redFluid, 0.88, 0.25, 72, 54, 0.70),
      _Blob(_pinkFluid, 0.55, 0.80, 86, 50, 0.62),
      _Blob(Color(0xFFE65100), 0.98, 0.60, 88, 64, 0.52),
      _Blob(_magentaFluid, 0.40, 0.06, 56, 36, 0.42),
    ],
  ),
  _CatData(
    name: 'Baby Accessories',
    bg: const Color(0xFF001A0F),
    blobs: const [
      _Blob(AppColors.primary, 0.72, 0.48, 105, 78, 0.80),
      _Blob(Color(0xFF00BCD4), 0.90, 0.22, 68, 52, 0.68),
      _Blob(_pinkFluid, 0.58, 0.82, 88, 52, 0.58),
      _Blob(Color(0xFF00897B), 1.0, 0.58, 82, 62, 0.50),
      _Blob(_purpleFluid, 0.45, 0.08, 58, 38, 0.38),
    ],
  ),
];

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildAppBar(context),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              itemCount: _categories.length,
              itemBuilder: (context, i) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _CategoryCard(data: _categories[i]),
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
}

class _CategoryCard extends StatelessWidget {
  final _CatData data;

  const _CategoryCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 130,
          child: CustomPaint(
            painter: _BlobPainter(bg: data.bg, blobs: data.blobs),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (data.showDot) ...[
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                    Text(
                      data.name,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BlobPainter extends CustomPainter {
  final Color bg;
  final List<_Blob> blobs;

  const _BlobPainter({required this.bg, required this.blobs});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = bg,
    );
    for (final b in blobs) {
      final paint = Paint()
        ..color = b.color.withValues(alpha: b.opacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 38);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * b.x, size.height * b.y),
          width: b.rx * 2,
          height: b.ry * 2,
        ),
        paint,
      );
    }
    final textShield = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [bg.withValues(alpha: 0.65), Colors.transparent],
        stops: const [0.0, 0.55],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), textShield);
  }

  @override
  bool shouldRepaint(covariant _BlobPainter old) =>
      old.bg != bg || old.blobs != blobs;
}
