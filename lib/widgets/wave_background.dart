import 'dart:math';
import 'package:flutter/material.dart';

/// Subtle flowing lines used behind the login screen and the green header.
/// MUST be placed as a direct child of a [Stack] (it returns Positioned.fill).
class WaveBackground extends StatelessWidget {
  final Color color;
  final double opacity;
  final int count;
  const WaveBackground({super.key, required this.color, this.opacity = 0.08, this.count = 5});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(painter: _WavePainter(color: color, opacity: opacity, count: count)),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final Color color;
  final double opacity;
  final int count;
  _WavePainter({required this.color, required this.opacity, required this.count});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (int i = 0; i < count; i++) {
      final path = Path();
      final yBase = size.height * (i + 1) / (count + 1);
      final amp = 12.0 + i * 4;
      final wl = size.width / (2.0 + i * 0.2);
      path.moveTo(0, yBase);
      for (double x = 0; x <= size.width; x += 6) {
        path.lineTo(x, yBase + sin((x / wl) * 2 * pi + i) * amp);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}