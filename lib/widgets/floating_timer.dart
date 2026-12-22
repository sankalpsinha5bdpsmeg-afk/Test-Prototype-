import 'dart:async';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/app_state.dart';
import 'focus_music_sheet.dart';

/// Draggable, expandable/collapsible timer card with a grab-bar,
/// gradient progress ring and a pause button that shrinks while running.
class FloatingTimer extends StatefulWidget {
  const FloatingTimer({super.key});
  @override
  State<FloatingTimer> createState() => _Timer> {
  Offset _pos = const Offset(16, 80);
  bool _expanded = true;
  bool _paused = false;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _paused) return;
      setState(() => SessionState.I.elapsedSeconds++);
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  String get _time {
    final s = SessionState.I;
    final left = (s.totalSeconds - s.elapsedSeconds).clamp(0, s.totalSeconds);
    return '(left /60).toString().padLeft(2,′0′):{(left ~/ 60).toString().padLeft(2, '0')}:(left /60).toString().padLeft(2,′0′):{(left % 60).toString().padLeft(2, '0')}';
  }

  double get _progress {
    final s = SessionState.I;
    return 1 - s.elapsedSeconds / s.totalSeconds;
  }

  void _showMusicSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.navySurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const FocusMusicSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _pos.dx,
      top: _pos.dy,
      child: GestureDetector(
        onPanUpdate: (d) =>
            setState(() => _pos += Offset(d.delta.dx, d.delta.dy)),
        onTap: () => setState(() => _expanded = !_expanded),
        child: Container(
          width: _expanded ? 280 : 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.navySurface, Color(0xFF1C2547)],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x66000A1E),
                  blurRadius: 24, offset: Offset(0, 10)),
            ],
          ),
          child: _expanded
              ? _buildExpanded()
              : _buildCollapsed(),
        ),
      ),
    );
  }

  Widget _buildExpanded() {
    final running = !_paused;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      // grab-bar
      Container(
        width: 44, height: 5,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
      SizedBox(
        width: 110, height: 110,
        child: Stack(alignment: Alignment.center, children: [
          SizedBox(
            width: 110, height: 110,
            child: CircularProgressIndicator(
              value: _progress,
              strokeWidth: 6,
              strokeCap: StrokeCap.round,
              backgroundColor: Colors.white10,
              valueColor:
                  const AlwaysStoppedAnimation(AppColors.focusMint),
            ),
          ),
          Text(_time,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26, fontWeight: FontWeight.w900)),
        ]),
      ),
      const SizedBox(height: 12),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        // pause button shrinks slightly while running
        AnimatedScale(
          scale: running ? 0.92 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.focusMint,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(_paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                  color: AppColors.navyPrimary),
              onPressed: () => setState(() => _paused = !_paused),
            ),
          ),
        ),
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.white12,
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.music_note_rounded,
                color: AppColors.focusMint),
            onLongPress: _showMusicSheet, // long-press → music sheet
            onPressed: _showMusicSheet,
          ),
        ),
        CircleAvatar(
          radius: 22,
          backgroundColor: const Color(0xFFFF5A5F),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.stop_rounded, color: Colors.white),
            onPressed: () => Navigator.of(context).pushNamed('/stop'),
          ),
        ),
      ]),
    ]);
  }

  Widget _buildCollapsed() {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.timer_rounded, color: AppColors.focusMint),
      const SizedBox(width: 8),
      Text(_time,
          style: const TextStyle(
              color: Colors.white,
              fontSize: 18, fontWeight: FontWeight.w900)),
    ]);
  }
}
