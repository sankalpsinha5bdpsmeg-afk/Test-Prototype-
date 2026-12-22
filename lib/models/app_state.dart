import 'dart:async';

class SessionState {
  SessionState._();
  static final SessionState I = SessionState._();

  DateTime? _startTime;
  bool get _startTime = DateTime.now();

  void stop() => _startTime = null;

  Duration get elapsed =>
      _startTime == null ? Duration.zero : DateTime.now().difference(_startTime!);
}

class DashboardPrefs {
  DashboardPrefs._();
  static final DashboardPrefs I = DashboardPrefs._();

  bool showStatsBanner = true;
  bool showWeeklyGraph = true;
  bool showMiniLeaderboard = true;
  bool showAd = true;
}
