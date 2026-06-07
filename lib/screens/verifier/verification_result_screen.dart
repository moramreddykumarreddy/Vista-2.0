import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../widgets/app_button.dart';

class VerificationResultScreen extends StatefulWidget {
  const VerificationResultScreen({super.key});

  @override
  State<VerificationResultScreen> createState() => _VerificationResultScreenState();
}

class _VerificationResultScreenState extends State<VerificationResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _scale = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resultType = (ModalRoute.of(context)?.settings.arguments as String?) ?? 'valid';
    final config = _getConfig(resultType);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [config['color1'] as Color, config['color2'] as Color],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon animation
              ScaleTransition(
                scale: _scale,
                child: Container(
                  width: 130, height: 130,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(config['icon'] as IconData, size: 72, color: Colors.white),
                ),
              ),
              const SizedBox(height: 32),
              Text(config['title'] as String, style: AppTypography.textTheme.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(config['subtitle'] as String, style: AppTypography.textTheme.bodyMedium?.copyWith(color: Colors.white.withOpacity(0.8)), textAlign: TextAlign.center),
              const SizedBox(height: 32),
              // Ticket info card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.25)),
                  ),
                  child: Column(
                    children: [
                      _InfoRow('Ticket ID', 'VMRDA-2025-001234'),
                      const SizedBox(height: 10),
                      _InfoRow('Visitor', 'Ravi Kumar'),
                      const SizedBox(height: 10),
                      _InfoRow('Attraction', 'Rushikonda Beach Park'),
                      const SizedBox(height: 10),
                      _InfoRow('Time Slot', '09:00 AM – 12:00 PM'),
                      const SizedBox(height: 10),
                      _InfoRow('Visitors', '2 Adult · 1 Child'),
                      const SizedBox(height: 10),
                      _InfoRow('Scanned at', '14:35:22 – Today'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Action buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.qrScanner),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: config['color1'] as Color,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        icon: const Icon(Icons.qr_code_scanner_rounded),
                        label: const Text('Scan Next Ticket', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.verifierDashboard, (_) => false),
                      child: Text('Back to Dashboard', style: TextStyle(color: Colors.white.withOpacity(0.8), fontWeight: FontWeight.w600)),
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

  Map<String, dynamic> _getConfig(String type) {
    switch (type) {
      case 'valid':
        return {
          'color1': const Color(0xFF28A745),
          'color2': const Color(0xFF20C997),
          'icon': Icons.check_circle_rounded,
          'title': 'Valid Ticket ✓',
          'subtitle': 'Ticket verified successfully.\nGrant entry to visitor.',
        };
      case 'used':
        return {
          'color1': const Color(0xFFFFC107),
          'color2': const Color(0xFFFF9800),
          'icon': Icons.replay_rounded,
          'title': 'Already Used',
          'subtitle': 'This ticket has already been\nscanned today. Do not allow entry.',
        };
      case 'expired':
        return {
          'color1': const Color(0xFFDC3545),
          'color2': const Color(0xFFB02A37),
          'icon': Icons.timer_off_rounded,
          'title': 'Ticket Expired',
          'subtitle': 'This ticket is past its valid\ndate. Entry not permitted.',
        };
      case 'invalid':
      default:
        return {
          'color1': const Color(0xFF6C757D),
          'color2': const Color(0xFF495057),
          'icon': Icons.cancel_rounded,
          'title': 'Invalid Ticket',
          'subtitle': 'QR code is not recognized.\nPlease verify with supervisor.',
        };
    }
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
      Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
    ],
  );
}
