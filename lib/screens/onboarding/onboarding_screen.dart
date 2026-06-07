import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/soft_background.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _currentPage = 0;

  static const List<_OnboardingPage> _pages = [
    _OnboardingPage(
      title: 'Discover Attractions',
      subtitle: 'Explore 20+ iconic parks, museums, beaches, and heritage sites across Visakhapatnam',
      icon: Icons.explore_rounded,
      emoji: '🗺️',
    ),
    _OnboardingPage(
      title: 'Easy Ticket Booking',
      subtitle: 'Book tickets in seconds with our seamless 5-step flow — no queues, no waiting',
      icon: Icons.confirmation_num_rounded,
      emoji: '🎫',
    ),
    _OnboardingPage(
      title: 'Unified Passes',
      subtitle: 'One pass, unlimited access. From daily explorer to annual patron — we have it all',
      icon: Icons.card_membership_rounded,
      emoji: '🪪',
    ),
    _OnboardingPage(
      title: 'QR Entry System',
      subtitle: 'Show your digital QR ticket at the entrance — fast, contactless, and eco-friendly',
      icon: Icons.qr_code_scanner_rounded,
      emoji: '📱',
    ),
  ];

  void _goNext() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      _goToLogin();
    }
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: SoftBackground(
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: _pages.length,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemBuilder: (context, i) => _OnboardingPageWidget(page: _pages[i], isDark: isDark),
            ),
            
            // Skip button
            Positioned(
              top: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextButton(
                    onPressed: _goToLogin,
                    child: Text(
                      'Skip',
                      style: AppTypography.textTheme.labelLarge?.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            // Bottom controls
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: Column(
                    children: [
                      SmoothPageIndicator(
                        controller: _controller,
                        count: _pages.length,
                        effect: ExpandingDotsEffect(
                          activeDotColor: AppColors.accent,
                          dotColor: AppColors.accent.withOpacity(0.2),
                          dotHeight: 8,
                          dotWidth: 8,
                          expansionFactor: 3,
                          spacing: 6,
                        ),
                      ),
                      const SizedBox(height: 32),
                      
                      AppButton(
                        label: _currentPage == _pages.length - 1 ? 'Get Started 🚀' : 'Next',
                        borderRadius: 28,
                        onPressed: _goNext,
                        suffixIcon: _currentPage < _pages.length - 1 ? Icons.arrow_forward_rounded : null,
                      ),
                      
                      if (_currentPage < _pages.length - 1) ...[
                        const SizedBox(height: 12),
                        AppButton(
                          label: 'Skip Intro',
                          borderRadius: 28,
                          onPressed: _goToLogin,
                          variant: AppButtonVariant.outlined,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage {
  final String title;
  final String subtitle;
  final IconData icon;
  final String emoji;
  const _OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.emoji,
  });
}

class _OnboardingPageWidget extends StatelessWidget {
  final _OnboardingPage page;
  final bool isDark;
  const _OnboardingPageWidget({required this.page, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Spacer(flex: 2),
          
          // Illustration - Circular emoji container with soft background gradients
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.04),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary.withOpacity(0.08), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.02),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Center(
              child: Text(
                page.emoji,
                style: const TextStyle(fontSize: 84),
              ),
            ),
          ),
          
          const Spacer(),
          
          // Text content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                Text(
                  page.title,
                  style: AppTypography.textTheme.displaySmall?.copyWith(
                    color: isDark ? Colors.white : AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 26,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 14),
                Text(
                  page.subtitle,
                  style: AppTypography.textTheme.bodyLarge?.copyWith(
                    color: AppColors.textLight,
                    fontSize: 15,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          const Spacer(flex: 3),
        ],
      ),
    );
  }
}
