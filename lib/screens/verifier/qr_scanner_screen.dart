import 'dart:math';
import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> with TickerProviderStateMixin {
  late AnimationController _scanCtrl;
  late Animation<double> _scanAnim;
  bool _isFlashOn = false;
  bool _isScanning = true;

  final _resultTypes = ['valid', 'used', 'expired', 'invalid'];

  @override
  void initState() {
    super.initState();
    _scanCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat(reverse: true);
    _scanAnim = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _scanCtrl, curve: Curves.easeInOut));

    // Auto-simulate scan after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _isScanning) _simulateScan();
    });
  }

  void _simulateScan() {
    final result = _resultTypes[Random().nextInt(_resultTypes.length)];
    Navigator.pushReplacementNamed(context, AppRoutes.verificationResult, arguments: result);
  }

  @override
  void dispose() {
    _scanCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera background (simulated)
          Positioned.fill(
            child: Container(
              color: const Color(0xFF0A0A0A),
              child: const Center(
                child: Text('📷', style: TextStyle(fontSize: 80)),
              ),
            ),
          ),
          // Overlay darkening
          Positioned.fill(
            child: ColorFiltered(
              colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcOver),
              child: Container(color: Colors.transparent),
            ),
          ),
          // Scanner frame
          Center(
            child: SizedBox(
              width: 260,
              height: 260,
              child: Stack(
                children: [
                  // Bright area
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.transparent,
                    ),
                  ),
                  // Corners
                  ..._buildCorners(),
                  // Scan line
                  AnimatedBuilder(
                    animation: _scanAnim,
                    builder: (_, __) => Positioned(
                      top: _scanAnim.value * 240,
                      left: 10, right: 10,
                      child: Container(
                        height: 3,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [Colors.transparent, AppColors.primary, Colors.transparent]),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Safe area controls
          SafeArea(
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                        ),
                      ),
                      const Spacer(),
                      Text('Scan Ticket', style: AppTypography.textTheme.titleLarge?.copyWith(color: Colors.white)),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => setState(() => _isFlashOn = !_isFlashOn),
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: _isFlashOn ? Colors.amber.withOpacity(0.3) : Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(_isFlashOn ? Icons.flash_on_rounded : Icons.flash_off_rounded, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
                // Instruction
                Text('Align QR code within frame', style: AppTypography.textTheme.bodyMedium?.copyWith(color: Colors.white70)),
                const SizedBox(height: 4),
                Text('Hold still – scanning...', style: AppTypography.textTheme.bodySmall?.copyWith(color: Colors.white38)),
                const Spacer(flex: 3),
                // Manual entry
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      TextButton.icon(
                        onPressed: _simulateScan,
                        icon: const Icon(Icons.keyboard_rounded, color: Colors.white54),
                        label: Text('Enter Code Manually', style: AppTypography.textTheme.bodyMedium?.copyWith(color: Colors.white54)),
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: _simulateScan,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('Simulate Scan (Demo)', style: AppTypography.textTheme.labelLarge?.copyWith(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCorners() {
    const size = 30.0;
    const thickness = 4.0;
    const color = AppColors.primary;
    const radius = 8.0;

    return [
      // TL
      Positioned(top: 0, left: 0, child: _Corner(size: size, thickness: thickness, color: color, radius: radius, corners: [true, false, false, false])),
      // TR
      Positioned(top: 0, right: 0, child: _Corner(size: size, thickness: thickness, color: color, radius: radius, corners: [false, true, false, false])),
      // BL
      Positioned(bottom: 0, left: 0, child: _Corner(size: size, thickness: thickness, color: color, radius: radius, corners: [false, false, true, false])),
      // BR
      Positioned(bottom: 0, right: 0, child: _Corner(size: size, thickness: thickness, color: color, radius: radius, corners: [false, false, false, true])),
    ];
  }
}

class _Corner extends StatelessWidget {
  final double size;
  final double thickness;
  final Color color;
  final double radius;
  final List<bool> corners; // TL, TR, BL, BR

  const _Corner({required this.size, required this.thickness, required this.color, required this.radius, required this.corners});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _CornerPainter(thickness: thickness, color: color, corners: corners),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final double thickness;
  final Color color;
  final List<bool> corners;

  const _CornerPainter({required this.thickness, required this.color, required this.corners});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeWidth = thickness..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final w = size.width, h = size.height;
    if (corners[0]) { // TL
      canvas.drawLine(Offset(thickness / 2, h * 0.4), Offset(thickness / 2, thickness / 2), paint);
      canvas.drawLine(Offset(thickness / 2, thickness / 2), Offset(w * 0.4, thickness / 2), paint);
    }
    if (corners[1]) { // TR
      canvas.drawLine(Offset(w - thickness / 2, h * 0.4), Offset(w - thickness / 2, thickness / 2), paint);
      canvas.drawLine(Offset(w - thickness / 2, thickness / 2), Offset(w * 0.6, thickness / 2), paint);
    }
    if (corners[2]) { // BL
      canvas.drawLine(Offset(thickness / 2, h * 0.6), Offset(thickness / 2, h - thickness / 2), paint);
      canvas.drawLine(Offset(thickness / 2, h - thickness / 2), Offset(w * 0.4, h - thickness / 2), paint);
    }
    if (corners[3]) { // BR
      canvas.drawLine(Offset(w - thickness / 2, h * 0.6), Offset(w - thickness / 2, h - thickness / 2), paint);
      canvas.drawLine(Offset(w - thickness / 2, h - thickness / 2), Offset(w * 0.6, h - thickness / 2), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
