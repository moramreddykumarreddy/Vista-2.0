import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../widgets/nav_widgets.dart';

class VerifierDashboardScreen extends StatelessWidget {
  const VerifierDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      ('142', 'Scanned Today', AppColors.primary, Icons.qr_code_scanner_rounded),
      ('138', 'Valid', AppColors.success, Icons.check_circle_rounded),
      ('3', 'Used', AppColors.warning, Icons.replay_rounded),
      ('1', 'Invalid', AppColors.error, Icons.cancel_rounded),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Verifier Dashboard', style: AppTypography.textTheme.headlineMedium?.copyWith(color: Colors.white)),
                        Text('Rushikonda Beach Park – Station A', style: AppTypography.textTheme.bodySmall?.copyWith(color: Colors.white54)),
                      ],
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.logout_rounded, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              // Date
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded, color: Colors.white54, size: 16),
                      const SizedBox(width: 8),
                      Text('Wednesday, 07 December 2025', style: AppTypography.textTheme.bodyMedium?.copyWith(color: Colors.white)),
                      const Spacer(),
                      Container(
                        width: 8, height: 8,
                        decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 6),
                      Text('On Duty', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.success)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Stats grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.4,
                  children: stats.map((s) => Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: s.$3.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: s.$3.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(s.$4, color: s.$3, size: 24),
                        const SizedBox(height: 8),
                        Text(s.$1, style: TextStyle(color: s.$3, fontSize: 28, fontWeight: FontWeight.w900)),
                        Text(s.$2, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 24),
              // Main actions
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      // Scan button – primary action
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.qrScanner),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8))],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.qr_code_scanner_rounded, color: Colors.white, size: 36),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Scan Ticket', style: AppTypography.textTheme.headlineSmall?.copyWith(color: Colors.white, fontSize: 22)),
                                  Text('Tap to open scanner', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Recent scans
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Recent Scans', style: AppTypography.textTheme.titleMedium?.copyWith(color: Colors.white)),
                            const SizedBox(height: 12),
                            ..._recentScans.map((s) => _RecentScanRow(scan: s)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  static final List<Map<String, dynamic>> _recentScans = [
    {'id': 'VMRDA-2025-001234', 'status': 'valid', 'time': '14:35'},
    {'id': 'VMRDA-2025-001102', 'status': 'valid', 'time': '14:31'},
    {'id': 'VMRDA-2025-000987', 'status': 'used', 'time': '14:28'},
    {'id': 'VMRDA-2025-001056', 'status': 'valid', 'time': '14:22'},
  ];
}

class _RecentScanRow extends StatelessWidget {
  final Map<String, dynamic> scan;
  const _RecentScanRow({required this.scan});

  Color get _statusColor {
    switch (scan['status']) {
      case 'valid': return AppColors.success;
      case 'used': return AppColors.warning;
      case 'expired': return AppColors.error;
      case 'invalid': return AppColors.secondary;
      default: return AppColors.textLight;
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Container(
          width: 8, height: 8,
          decoration: BoxDecoration(color: _statusColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(scan['id']!, style: const TextStyle(color: Colors.white70, fontSize: 12, fontFamily: 'monospace'))),
        Text(scan['time']!, style: const TextStyle(color: Colors.white38, fontSize: 11)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: _statusColor.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
          child: Text(scan['status']!.toString().toUpperCase(), style: TextStyle(color: _statusColor, fontSize: 9, fontWeight: FontWeight.w700)),
        ),
      ],
    ),
  );
}
