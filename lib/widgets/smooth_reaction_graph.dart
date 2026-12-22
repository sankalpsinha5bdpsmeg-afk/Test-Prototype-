import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';

/// Smooth Catmull-Rom → cubic Bézier curve. No zigzag lines.
class SmoothReactionGraph extends StatelessWidget {
  const SmoothReactionGraph({super.key, required this.points});
  final List<double> points;

  Path _smoothPath(Size size) {
    if (points.length < 2) return Path();
    final stepX = size.width / (points.length - 1);
    final maxY = points.reduce(max).clamp(1.0, double.infinity);

    Offset pt(int i) => Offset(
        i * stepX,
        size.height - (points[i] / maxY) * size.height * 0.9 - 8);

    final path = Path()..moveTo(pt(0).dx, pt(0).dy);
    for (var i = 0; i < points.length - 1; i++) {
      final p0 = pt(max(i - 1, 0));
      final p1 = pt(i);
      final p2 = pt(i + 1);
      final p3 = pt(min(i + 2, points.length - 1));
      final c1 = Offset(
          p2.dx - (p3.dx - p0.dx) / 6, p2.dy - (p3.dy - p0.dy) / 6);
      final c2 = Offset(
          p2.dx - (p2.dx - p1.dx) / 6, p2.dy - (p2.dy - p1.dy) / 6);
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }
    return path;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return CustomPaint(
        size: Size(constraints.maxWidth, 120),
        painter: _CurvePainter(_smoothPath(Size(constraints.maxWidth, 120))),
      );
    });
  }
}

class _CurvePainter extends CustomPainter {
  _CurvePainter(this.line);
  final Path line;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(line, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(colors: [
        AppColors.focusMint, Color(0xFF35E0A1)
      ]).createShader(Offset.zero & size));

    final fill = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(fill, Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.focusMint.withValues(alpha:0.25),
          AppColors.focusMint.withValues(alpha:0.0),
        ]).createShader(Offset.zero & size));
  }

  @override
  bool shouldRepaint(covariant _CurvePainter old) => old.line != line;
}

