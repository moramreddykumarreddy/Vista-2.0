import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../widgets/nav_widgets.dart';
import 'unified_pass_booking_screen.dart';

class PassesScreen extends StatelessWidget {
  const PassesScreen({super.key});

  static const _passes = [
    _UnifiedPassOption(
      title: 'Unified Pass for All\nVMRDA Facilities (Parks &\nMuseums)',
      subtitle: 'Parks, Museums & All Attractions',
      icon: Icons.account_balance_rounded,
      color: Color(0xFFE8F4FD),
      iconColor: Color(0xFF1565C0),
    ),
    _UnifiedPassOption(
      title: 'Unified Pass for Parks &\nKailasagiri',
      subtitle: 'All Parks including Kailasagiri',
      icon: Icons.park_rounded,
      color: Color(0xFFE8F5E9),
      iconColor: Color(0xFF2E7D32),
    ),
    _UnifiedPassOption(
      title: 'Unified Pass for All\nMuseums',
      subtitle: 'All VMRDA Museums',
      icon: Icons.museum_rounded,
      color: Color(0xFFFCE4EC),
      iconColor: Color(0xFFC62828),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Unified Passes'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // ── Header banner ───────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.12),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.confirmation_num_rounded, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Options Available for\nUnified Pass',
                        style: AppTypography.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'One pass. Unlimited Visakhapatnam.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── Pass options ────────────────────────────────
          ..._passes.map((pass) => _PassOptionCard(pass: pass)),

          const SizedBox(height: 16),

          // ── Footer note ─────────────────────────────────
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border.withOpacity(0.5), width: 1),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline_rounded, color: AppColors.primary, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'All unified passes include free parking & priority entry at all VMRDA facilities.',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data model ────────────────────────────────────────────────
class _UnifiedPassOption {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color iconColor;
  const _UnifiedPassOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.iconColor,
  });
}

// ── Pass option card ──────────────────────────────────────────
class _PassOptionCard extends StatelessWidget {
  final _UnifiedPassOption pass;
  const _PassOptionCard({required this.pass});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => UnifiedPassBookingScreen(passTitle: pass.title),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon box
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: pass.color,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(pass.icon, color: pass.iconColor, size: 32),
            ),
            const SizedBox(width: 16),
            // Title + subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pass.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    pass.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            // Arrow
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
