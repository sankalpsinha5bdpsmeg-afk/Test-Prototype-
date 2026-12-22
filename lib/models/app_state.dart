import 'dart:async';

class SessionState {
  SessionState._();
  static final SessionState I = SessionState._();

  DateTime? _startTime;
  bool get running => _startTime != null;

  void start() => _startTime = DateTime.now();
  void stop() => _startTime = null;

  Duration get elapsed => _startTime == null
      ? Duration.zero
      : DateTime.now().difference(_startTime!);
}

class DashboardPrefs {
  DashboardPrefs._();
  static final DashboardPrefs I = DashboardPrefs._();

  bool showStatsBanner = true;
  bool showWeeklyGraph = true;
  bool showMiniLeaderboard = true;
  bool showAd = true;
}

class UserStats {
  UserStats({required this.name, required this.focusMinutes});

  final String name;
  final int focusMinutes;
}

final List<UserStats> leaderboardUsers = [
  UserStats(name: 'Aria', focusMinutes: 320),
  UserStats(name: 'Noah', focusMinutes: 280),
  UserStats(name: 'You', focusMinutes: 252),
  UserStats(name: 'Mia', focusMinutes: 190),
  UserStats(name: 'Leo', focusMinutes:

After pasting, run:

```bash
flutter clean && flutter pub get && flutter analyze
