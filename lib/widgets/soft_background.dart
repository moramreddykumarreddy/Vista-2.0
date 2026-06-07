import 'dart:math';
import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class SoftBackground extends StatelessWidget {
  final Widget child;

  const SoftBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _GeometricPatternPainter(isDark: isDark),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GeometricPatternPainter extends CustomPainter {
  final bool isDark;

  _GeometricPatternPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isDark ? Colors.white.withOpacity(0.04) : AppColors.primary.withOpacity(0.04) // Subtle Green tint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Draw isometric cube grids at corners to match the reference look
    _drawCubeGrid(canvas, paint, size.width, size.height);
  }

  void _drawCubeGrid(Canvas canvas, Paint paint, double width, double height) {
    // Top-right grid
    _drawIsometricGridAt(canvas, paint, Offset(width - 20, 80), 24, 4);

    // Bottom-left grid
    _drawIsometricGridAt(canvas, paint, Offset(20, height - 120), 24, 4);

    // Bottom-right grid
    _drawIsometricGridAt(canvas, paint, Offset(width - 50, height - 60), 24, 4);
    
    // Top-left grid
    _drawIsometricGridAt(canvas, paint, const Offset(30, 120), 24, 3);
  }

  void _drawIsometricGridAt(Canvas canvas, Paint paint, Offset center, double size, int depth) {
    final angle30 = 30 * pi / 180;
    final angle150 = 150 * pi / 180;

    for (int x = -depth; x <= depth; x++) {
      for (int y = -depth; y <= depth; y++) {
        // Soft round boundary check
        if (x.abs() + y.abs() > depth) continue;

        // Calculate standard isometric coordinates
        final dx = center.dx + (x - y) * size * cos(angle30);
        final dy = center.dy + (x + y) * size * sin(angle30);
        final pt = Offset(dx, dy);

        // Draw axes lines (y-axis down, x/z at 30 and 150 degrees)
        canvas.drawLine(pt, Offset(pt.dx + size * cos(angle30), pt.dy + size * sin(angle30)), paint);
        canvas.drawLine(pt, Offset(pt.dx + size * cos(angle150), pt.dy + size * sin(angle150)), paint);
        canvas.drawLine(pt, Offset(pt.dx, pt.dy + size), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
