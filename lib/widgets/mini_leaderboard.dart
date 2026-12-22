import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';
import '../models/app_state.dart';

class MiniLeaderboard extends StatelessWidget {
  const MiniLeaderboard({super.key, required this.users});

  final List<UserStats> users;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.navySurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Mini leaderboard',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 16)),
          const SizedBox(height: 12),
          ...users.map((u) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor:
                          AppColors.focusMint.withValues(alpha: 0.15),
                      child: Text(
                        u.name.isNotEmpty ? u.name[0].toUpperCase() : '?',
                        style: const TextStyle(
                            color: AppColors.focusMint,
                            fontWeight: FontWeight.w900,
                            fontSize: 13),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(u.name,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 14)),
                    ),
                    Text('${u.focusMinutes}m',
                        style: const TextStyle(
                            color: AppColors.focusMint,
                            fontWeight: FontWeight.w800,
                            fontSize: 13)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
