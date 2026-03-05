import 'package:aman_task/core/constants/app_colors.dart';
import 'package:aman_task/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class _OnboardSlide {
  final String imageUrl;
  final String title;
  final String subtitle;
  final Color bgFrom;
  final Color bgTo;

  const _OnboardSlide({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.bgFrom,
    required this.bgTo,
  });
}

const List<_OnboardSlide> _slides = [
  _OnboardSlide(
    imageUrl:
        'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=600&q=80',
    title: 'Start Journey\nWith Us',
    subtitle: 'Smart, Gorgeous & Fashionable\nCollection',
    bgFrom: Color(0xFFDDF0F0),
    bgTo: Color(0xFFF7FAFA),
  ),
  _OnboardSlide(
    imageUrl:
        'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
    title: 'Best Quality\nFor Your Baby',
    subtitle: 'Premium fabrics, safe for your\nlittle one\'s delicate skin',
    bgFrom: Color(0xFFEAF4FF),
    bgTo: Color(0xFFF8FBFF),
  ),
  _OnboardSlide(
    imageUrl:
        'https://images.unsplash.com/photo-1567113463300-102a7eb3cb26?w=600&q=80',
    title: 'Fast & Easy\nShopping',
    subtitle: 'Shop anywhere, anytime.\nEasy checkout & fast delivery',
    bgFrom: Color(0xFFFFF0F5),
    bgTo: Color(0xFFFFF8FA),
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    } else {
      context.go(AppRoutes.signIn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _slides.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) => _SlidePage(slide: _slides[index]),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 14, left: 20),
              child: _currentPage < _slides.length - 1
                  ? GestureDetector(
                      onTap: () => context.go(AppRoutes.signIn),
                      child: Text(
                        'Skip',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textMedium,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 12, right: 20),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.15),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.35),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 24,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _BottomOverlay(
              currentPage: _currentPage,
              total: _slides.length,
              onNext: _nextPage,
              isLast: _currentPage == _slides.length - 1,
              slide: _slides[_currentPage],
            ),
          ),
        ],
      ),
    );
  }
}

class _SlidePage extends StatelessWidget {
  final _OnboardSlide slide;

  const _SlidePage({required this.slide});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [slide.bgFrom, slide.bgTo, Colors.white],
              stops: const [0.0, 0.55, 1.0],
            ),
          ),
        ),
        Positioned(
          top: size.height * 0.08,
          left: size.width * 0.08,
          right: size.width * 0.08,
          height: size.height * 0.52,
          child: _ProductImage(url: slide.imageUrl),
        ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: size.height * 0.38,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.white, Colors.white],
                stops: [0.0, 0.4, 1.0],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProductImage extends StatelessWidget {
  final String url;

  const _ProductImage({required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: Image.network(
        url,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(32),
            ),
            child: const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: 2.5,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stack) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.child_care,
                  size: 80,
                  color: AppColors.primary.withValues(alpha: 0.6),
                ),
                const SizedBox(height: 12),
                Text(
                  'Baby Clothes',
                  style: GoogleFonts.poppins(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BottomOverlay extends StatelessWidget {
  final int currentPage;
  final int total;
  final VoidCallback onNext;
  final bool isLast;
  final _OnboardSlide slide;

  const _BottomOverlay({
    required this.currentPage,
    required this.total,
    required this.onNext,
    required this.isLast,
    required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 36),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.15),
              end: Offset.zero,
            ).animate(anim),
            child: child,
          ),
        ),
        child: Column(
          key: ValueKey(currentPage),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              slide.title,
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A2A2A),
                height: 1.2,
              ),
            ),
            const SizedBox(height: 10),

            Text(
              slide.subtitle,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF7A9A9A),
                height: 1.55,
              ),
            ),
            const SizedBox(height: 28),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: List.generate(total, (i) {
                    final isActive = i <= currentPage;
                    final isCurrent = i == currentPage;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      width: isCurrent ? 26 : 8,
                      height: 4,
                      margin: const EdgeInsets.only(right: 5),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primary
                            : AppColors.primary.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  }),
                ),

                const Spacer(),

                GestureDetector(
                  onTap: onNext,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(
                      horizontal: isLast ? 28 : 22,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.35),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          isLast ? 'Get Started' : 'Next',
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        if (!isLast) ...[
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 13,
                            color: Colors.white,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
