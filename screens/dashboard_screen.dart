import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/session_state.dart';
import '../widgets/floating_timer.dart';
import '../widgets/mini_leaderboard.dart';
import '../widgets/rio_bottom_nav.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: dark
          ? AppColors.navyPrimary
          : AppColors.navyPrimary, // hero screens stay navy in both themes
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (SessionState.I.running)
                  const FloatingTimer(),
                const SizedBox(height: 16),
                // ...stats banner, weekly graph, ad card etc. (as before)
                MiniLeaderboard(users: leaderboardUsers),
              ],
            ),
          ),
          RioBottomNav(
            currentIndex: _navIndex,
            onTap: (i) => setState(() => _navIndex = i),
          ),
        ]),
      ),
    );
  }
}
