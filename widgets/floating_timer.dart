import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../models/session_state.dart';
import 'focus_music_sheet.dart';
import 'dart:math' as math;

class FloatingTimer extends StatefulWidget {
  const FloatingTimer({super.key});
  @override
  State<FloatingTimer> createState() => _FloatingTimerState();
}

class _FloatingTimerState extends State<FloatingTimer>
    with SingleTickerProviderStateMixin {
  bool _fullscreen = false;
  bool _showExtras = true;
  late AnimationController _expand;

  @override
  void initState() {
    super.initState();
    _expand = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 350));
  }

  void _toggleFullscreen() {
    setState ? _expand.forward() : _expand.reverse();
  }

  @override
  void dispose() { _expand.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final s = SessionState.I;

    return AnimatedBuilder(
      animation: Listenable.merge([_expand, s]),
      builder: (context, _) {
        final t = Curves.easeOutCubic.transform(_expand.value);
        return Container(
          margin: EdgeInsets.symmetric(
              horizontal: 20 + (1 - t) * 0, vertical: 8 + (1 - t) * 0),
          // ── 3D cast: layered shadows ──
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x33000A1E), blurRadius: 24, offset: Offset(0, 10)),
              BoxShadow(
                  color: Color(0x1A000A1E), blurRadius: 60, offset: Offset(0, 24)),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: dark
                      ? [AppColors.navySurface, AppColors.navyPrimary]
                      : [Colors.white, const Color(0xFFEFF5F2)],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _grabBar(),          // drag handle → expand/ctimerRing(s, t),    // gradient ring = time left
                  if (_showExtras && t > 0.2) ...[
                    const SizedBox(height: 12),
                    _extraRow(s, dark),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// popup vs fullscreen
  Widget _grabBar() {
    return GestureDetector(
      onTap: _toggleFullscreen,
      onVerticalDragEnd: (d) {
        if ((d.primaryVelocity ?? 0) < -150 && !_fullscreen) _toggleFullscreen();
        if ((d.primaryVelocity ?? 0) > 150 && _fullscreen) _        child: Container(
          width: 48, height: 5,
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.35),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ),
    );
  }

  /// Circular progress ring — gradient sweep matches round timer screen.
  Widget _timerRing(SessionState s, double t) {
    final size = 160 + t * 100; // grows toward fullscreen
    return SizedBox(
      width: size, height: size,
      child: Stack(alignment: Alignment.center, children: [
        CustomPaint(
          size: Size.square(size),
          painter: _RingPainter(progress: s.progress),
        ),
        Column(mainAxisSize: MainAxisSize.min, children: [
          Text(
            _fmt(s.remaining),
            style: AppTextStyles.body(true).copyWith(
              fontSize: 32 + t * 16,
              fontWeight: FontWeight.w900,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(s.enforced ? 'ENFORCED' : 'FOCUS',
              style: AppTextStyles.body(true)
                  .copyWith(fontSize: 10, letterSpacing: 2,
                      color: AppColors.focusMint)),
          const SizedBox(height: 10),

          // ── Pause button: SHRINKS while running ──
          _pauseButton(s),
        ]),
      ]),
    );
  }

  Widget _pauseButton(SessionState s) {
    final running = s.running && !s.paused;
    final size = running ? 44.0 : 64.0;   // smaller when running
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutBack,
      width: size, height: size,
      child: FloatingActionButton(
        onPressed: () { s.paused = !s.paused; },
        backgroundColor: AppColors.focusMint,
        child: Icon(running ? Icons.pause_rounded : Icons.play_arrow_rounded,
            color: AppColors.navyPrimary, size: size * 0.5),
      ),
    );
  }

  /// Eye (hide extras) + music (long-press → options) row.
  Widget _extraRow(SessionState s, bool dark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          tooltip: 'Hide extra info',
          onPressed: () => setState(() => _showExtras = false),
          icon: const Icon(Icons.visibility_off_rounded, size: 20),
          color: AppColors.textSecondary(dark),
        ),
        // 🎵 hold to change focus music
        GestureDetector(
          onLongPress: () => showFocusMusicSheet(context),
          child: Icon(Icons.music_note_rounded,
              size: 22, color: AppColors.textSecondary(dark)),
        ),
        Text('${(s.progress * 100).toStringAsFixed(0)}% of period done',
            style: AppTextStyles.body(dark)
                .copyWith(fontSize: 12, color: AppColors.textSecondary(dark))),
      ],
    );
  }

  String _fmt(int sec) =>
      '(sec /60).toString().padLeft(2,′0′):{(sec ~/ 60).toString().padLeft(2, '0')}:(sec /60).toString().padLeft(2,′0′):{(sec % 60).toString().padLeft(2, '0')}';
}

/// Smooth gradient sweep ring (same visual as previous screen's round timer).
class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 8;
    final stroke = 10.0;

    canvas.drawCircle(c, r, Paint()
      ..style = PaintingStyle.stroke..strokeWidth = stroke
      ..color = Colors.white.withOpacity(0.12));

    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, Paint()
      ..style = PaintingStyle.stroke..strokeWidth = stroke..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: 3 * math.pi / 2,
        colors: [AppColors.focusMint, Color(0xFF35E0A1)],
      ).createShader(rect));
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}
