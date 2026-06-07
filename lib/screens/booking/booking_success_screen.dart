import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../models/models.dart';
import '../../widgets/app_button.dart';

class BookingSuccessScreen extends StatefulWidget {
  const BookingSuccessScreen({super.key});

  @override
  State<BookingSuccessScreen> createState() => _BookingSuccessScreenState();
}

class _BookingSuccessScreenState extends State<BookingSuccessScreen>
    with TickerProviderStateMixin {
  late AnimationController _checkCtrl;
  late AnimationController _cardCtrl;
  late Animation<double> _checkScale;
  late Animation<double> _cardSlide;

  final String _bookingId = 'VMRDA-2025-${1000 + Random().nextInt(9000)}';

  @override
  void initState() {
    super.initState();
    _checkCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _cardCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _checkScale = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _checkCtrl, curve: Curves.elasticOut));
    _cardSlide = Tween<double>(begin: 60, end: 0).animate(CurvedAnimation(parent: _cardCtrl, curve: Curves.easeOut));

    _checkCtrl.forward().then((_) => _cardCtrl.forward());
  }

  @override
  void dispose() {
    _checkCtrl.dispose();
    _cardCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final attraction = ModalRoute.of(context)?.settings.arguments as AttractionModel?;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),
              // Success animation
              ScaleTransition(
                scale: _checkScale,
                child: Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: AppColors.success.withOpacity(0.4), blurRadius: 20, spreadRadius: 5)],
                  ),
                  child: const Icon(Icons.check_rounded, color: Colors.white, size: 56),
                ),
              ),
              const SizedBox(height: 20),
              Text('Booking Confirmed! 🎉', style: AppTypography.textTheme.headlineLarge?.copyWith(color: Colors.white)),
              const SizedBox(height: 8),
              Text('Your ticket is ready', style: AppTypography.textTheme.bodyMedium?.copyWith(color: Colors.white70)),
              const SizedBox(height: 30),
              // Ticket card
              Expanded(
                child: AnimatedBuilder(
                  animation: _cardCtrl,
                  builder: (_, child) => Transform.translate(
                    offset: Offset(0, _cardSlide.value),
                    child: child,
                  ),
                  child: SingleChildScrollView(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Booking ID', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
                                    Text(_bookingId, style: AppTypography.textTheme.labelMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                const Divider(),
                                const SizedBox(height: 12),
                                if (attraction != null) ...[
                                  Text(attraction.name, style: AppTypography.textTheme.headlineSmall, textAlign: TextAlign.center),
                                  const SizedBox(height: 4),
                                  Text(attraction.location, style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
                                ],
                                const SizedBox(height: 20),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
                                  child: QrImageView(
                                    data: '$_bookingId|${attraction?.id ?? "VISTA"}|TICKET',
                                    version: QrVersions.auto,
                                    size: 180,
                                    eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: AppColors.primary),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text('Show this QR at the entrance', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // Action buttons
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Share',
                        onPressed: () {},
                        variant: AppButtonVariant.outlined,
                        prefixIcon: Icons.share_rounded,
                        textColor: Colors.white,
                        borderColor: Colors.white.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppButton(
                        label: 'My Tickets',
                        onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.main, (_) => false),
                        suffixIcon: Icons.confirmation_num_rounded,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
