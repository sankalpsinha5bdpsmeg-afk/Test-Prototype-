import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/app_state.dart';

/// Top-X% leaderboard card with an "Open IDNFLS" link button.
class MiniLeaderboard extends StatelessWidget {
  const MiniLeaderboard({super.key, required this.users});
  final List<LeaderboardUser> users;

  @override
  Widget build(BuildContext context) {
    // top X% — here: top 40% of users
    final sorted = [...users]..sort((a, b) => b.points.compareTo(a.points));
    final topCount = (sorted.length * 0.4).ceil();
    final top = sorted.take(topCount).toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.navySurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: x)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('LEADERBOARD',
            style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2)),
        const SizedBox(height: 10),
        ...top.asMap().entries.map((e) {
          final u = e.value;
          final medal = ['🥇', '🥈', '🥉'][e.key] ?? '${e.key + 1}.';
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(children: [
              Text(medal,
                  style: const TextStyle(fontSize: 14, color: Colors.white)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(u.name,
                    style: TextStyle(
                        color: u.isMe
                            ? AppColors.focusMint
                            : Colors.white,
                        fontWeight:
                            u.isMe ? FontWeight.w900 : FontWeight.w600)),
              ),
              Text('${u.points} pts',
                  style: const TextStyle(
                      color: Colors.white54, fontWeight: FontWeight.w600)),
            ]),
          );
        }),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.focusMint, width: 1.5),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {}, // navigate to full IDNFLS screen
          icon: const Icon(Icons.grid_view_rounded,
              size: 18, color: AppColors.focusMint),
          label: const Text('Open IDNFLS',
              style: TextStyle(
                  color: AppColors.focusMint,
                  fontWeight: FontWeight.w800)),
        ),
      ]),
    );
  }
}
