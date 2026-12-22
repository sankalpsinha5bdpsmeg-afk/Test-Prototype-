import 'dart:math';
import 'package:flutter/material.dart';

/// Smooth cubic-spline curve — no zigzag lines.
class SmoothReactionGraph extends StatelessWidget {
  const SmoothReactionGraph({super.key, required this.points});
  final List<double> points; // daily values

  Path _smoothPath(Size size) {
    if (points.length < 2) return Path();
    final stepX = size.width / (points.length - 1);
    final maxY = points.reduce(max).clamp(1, double.infinity);

    Offset pt(int i) => Offset(i * stepX,
        size.height - (points[i] / maxY) * size.height * 0.9 - 8);

    final path = Path()..moveTo(pt(0).dx, pt(0).dy);
    // Catmull-Rom → cubic Bézier for smooth curves through every point.
    for (var i = 0; i < points.length - 1; i++) {
      final p0 = pt(max(i - 1, 0)), p1 = pt(i),
            p2 = pt(i + 1), p3 = pt(min(i + 2, points.length - 1));
      final c1 = Offset(p2.dx - (p3.dx - p0.dx) / 6,
                        p2.dy - (p3.dy - p0.dy) / 6);
      final c2 = Offset(p2.dx - (p3.dx - p0.dx) / 3,
                        p2.dy - (p3.dy - p0.dy) / 3);
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }
    return path;
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 120),
      painter: _CurvePainter(_smoothPath),
    );
  }
}

class _CurvePainter extends CustomPainter {
  _CurvePainter(this.buildPath);
  final Path Function(Size) buildPath;

  @override
  void paint(Canvas canvas, Size size) {
    final line = buildPath(size);
    // Gradient stroke
    canvas.drawPath(line, Paint()
      ..style = PaintingStyle.stroke..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(colors: [
        AppColors.focusMint, Color(0xFF35E0A1)
      ]).createShader(Offset.zero & size));

    // Soft fill under curve
    final fill = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)..close();
    canvas.drawPath(fill, Paint()
      ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [
        AppColors.focusMint.withOpacity(0.25),
        AppColors.focusMint.withOpacity(0.0),
      ]).createShader(Offset.zero & size));
  }

  @override
  bool shouldRepaint(covariant _CurvePainter old) => true;
}
