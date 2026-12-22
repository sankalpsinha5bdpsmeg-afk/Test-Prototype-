import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/app_state.dart';
import '../widgets/floating_timer.dart';
import '../widgets/mini_leaderboard.dart';
import '../widgets/parabolic_stretch.dart';
import '../widgets/rio_bottom_nav.dart';
import '../widgets/smooth_reaction_graph.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  void _startSession() {
    setState(() => SessionState.I.start());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navyPrimary,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ParabolicStretch(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Start button (only when no session running)
                    if (!SessionState.I.running)
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.focusMint,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: _startSession,
                        icon: const Icon(Icons.play_arrow_rounded,
                            color: AppColors.navyPrimary),
                        label: const Text('Start focus session',
                            style: TextStyle(
                                color: AppColors.navyPrimary,
                                fontWeight: FontWeight.w900,
                                fontSize: 16)),
                      ),
                    if (SessionState.I.running) ...[
                      const SizedBox(height: 8),
                      const Text('Session running — timer is floating above',
                          style: TextStyle(color: Colors.white54)),
                    ],
                    const SizedBox(height: 16),
                    if (DashboardPrefs.I.showStatsBanner) _statsBanner(),
                    const SizedBox(height: 16),
                    if (DashboardPrefs.I.showWeeklyGraph)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.navySurface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Weekly reactions',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900)),
                            const SizedBox(height: 8),
                            SmoothReactionGraph(
                                points: [40, 65, 50, 80, 60, 90, 75]),
                          ],
                        ),
                      ),
                    const SizedBox(height: 16),
                    if (DashboardPrefs.I.showMiniLeaderboard)
                      MiniLeaderboard(users: leaderboardUsers),
                    const SizedBox(height: 16),
                    if (DashboardPrefs.I.showAd) _adCard(),
                  ],
                ),
              ),
            ),
            RioBottomNav(
              currentIndex: _navIndex,
              onTap: (i) => setState(() => _navIndex = i),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statsBanner() => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [
            AppColors.navySurface,
            Color(0xFF1C2547),
          ]),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _stat('12', 'Sessions'),
            _stat('4.2h', 'Focus'),
            _stat('280ms', 'Avg reaction'),
          ],
        ),
      );

  Widget _stat(String v, String l) => Column(
        children: [
          Text(v,
              style: const TextStyle(
                  color: AppColors.focusMint,
                  fontSize: 20,
                  fontWeight: FontWeight.w900)),
          Text(l,
              style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      );

  Widget _adCard() => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.navySurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: const Row(
          children: [
            Icon(Icons.campaign_rounded, color: AppColors.focusMint),
            SizedBox(width: 12),
            Expanded(
              child: Text('Sponsored — try FocusFlow Pro',
                  style: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
      );
}
