import 'package:flutter/material.dart';
import '../models/dashboard_data.dart';
import '../core/theme/app_colors.dart';

/// Mini leaderboard card for the dashboard.
/// Shows "You are in the top {X}%" instead of #{rank}.
class MiniLeaderboard extends StatelessWidget {
  const MiniLeaderboard({super.key, required this.users});
  final List<LeaderboardUser> users;

  int get _myRank => users.indexWhere((u) => u.isMe) + 1;

  /// top % = ceil(rank / total * 100)
  String get _topPercent {
    if (_myRank <= 0) return '--';
    final pct = (_myRank / users.length * 100).ceil();
    return '$pct';
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? AppColors.navySurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.emoji_events_rounded,
              color: AppColors.focusMint, size: 20),
          const SizedBox(width: 8),
          Text('LEADERBOARD',
              style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary(dark))),
          const Spacer(),
          // ── "Leaderboard" link (goes to full screen) ──
          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/leaderboard'),
            child: const Text('Leaderboard',
                style: TextStyle(
                    color: AppColors.focusMint,
                    fontWeight: FontWeight.w800, fontSize: 12)),
          ),
        ]),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w900,
                color: dark ? Colors.white : AppColors.navyPrimary),
            children: [
              const TextSpan(text: 'You are in the top '),
              TextSpan(
                  text: '{$_topPercent}%',
                  style: const TextStyle(color: AppColors.focusMint)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // ── IDNFLS button, placed suitably under the ranking line ──
        SizedBox(
          width: double.infinity, height: 44,
          child: OutlinedButton.icon(
            style BorderSide(color: AppColors.focusMint, width: 1.5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Navigator.pushNamed(context, '/idnfls'),
            icon: const Icon(Icons.grid_view_rounded,
                size: 18, color: AppColors.focusMint),
            label: const Text('Open IDNFLS',
                FontWeight.w800)),
          ),
        ),
      ]),
    );
  }
}
