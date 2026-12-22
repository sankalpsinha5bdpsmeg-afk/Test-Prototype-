/// models/dashboard_prefs.dart
class DashboardPrefs {
  DashboardPrefs._();
  static final DashboardPrefs I = DashboardPrefs._();

  bool showStatsBanner   = true;
  bool showWeeklyGraph   = true;
  bool showMiniLeaderboard = true;
  bool showAd            = true;
  bool showIdnflsButton  = true;
}
/// In Settings → Appearance: switches for each dashboard section.
class AppearanceSettingsSection extends StatefulWidget { /* ... */ }

class _AppearanceSettingsSectionState extends State<AppearanceSettingsSection
class _AppearanceSettingsSectionState
    extends State<AppearanceSettingsSection> {
  @override
  Widget build(BuildContext context) {
    final p = DashboardPrefs.I;
    return Column(children: [
      const Text('Dashboard customization',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
      const SizedBox(height: 8),
      SwitchListTile(
        title: const Text('Stats banner'),
        value: p.showStatsBanner,
        onChanged: (v) => setState(() => p.showStatsBanner = v),
      ),
      SwitchListTile(
        title: const Text('Weekly reaction graph'),
        value: p.showWeeklyGraph,
        onChanged: (v) => setState(() => p.showWeeklyGraph = v),
      ),
      SwitchListTile(
        title: const Text('Mini leaderboard'),
        value: p.showMiniLeaderboard,
        onChanged: (v) => setState(() => p.showMiniLeaderboard = v),
      ),
      SwitchListTile(
        title: const Text('Sponsored ad card'),
        value: p.showAd,
        onChanged: (v) => setState(() => p.showAd = v),
      ),
      SwitchListTile(
        title: const Text('IDNFLS quick button'),
        value: p.showIdnflsButton,
        onChanged: (v) => setState(() => p.showIdnflsButton = v),
      ),
    ]);
  }
}
