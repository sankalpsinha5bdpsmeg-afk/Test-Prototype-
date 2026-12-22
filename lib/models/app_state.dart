import 'package:flutter/material.dart';

/// ── Session state ──
class SessionState {
  SessionState._();
  static final SessionState I = SessionState._();

  bool running = false;
  int elapsedSeconds = 0;
  int get totalSeconds => 25 * 60; // 25-minute session

  void start() {
    running = true;
    elapsedSeconds = 0;
  }

  void stop() {
    running = false;
    elapsedSeconds = 0;
  }
}

/// ── Leaderboard ──
class LeaderboardUser {
  LeaderboardUser(this.name, this.points, {this.isMe = false});
  final String name;
  final int points;
  final bool isMe;
}

final leaderboardUsers = [
  LeaderboardUser('Aisha', 980),
  LeaderboardUser('Ben', 870),
  LeaderboardUser('You', 810, isMe: true),
  LeaderboardUser('Cara', 700),
  LeaderboardUser('Dev', 650),
  LeaderboardUser('Eli', 600),
  LeaderboardUser('Fay', 540),
  LeaderboardUser('Gus', 480),
  LeaderboardUser('Hana', 420),
  LeaderboardUser('Ivo', 380),
];

/// ── Dashboard customization prefs ──
class DashboardPrefs {
  DashboardPrefs._();
  static final DashboardPrefs I = DashboardPrefs._();

  bool showStatsBanner     = true;
  bool showWeeklyGraph     = true;
  bool showMiniLeaderboard = true;
  bool showAd              = true;
  bool showIdnflsButton    = true;
}
