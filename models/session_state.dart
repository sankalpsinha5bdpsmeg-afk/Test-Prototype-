/// Central session state so the floating widget, fullscreen view,
/// and exit flow all read the same source of truth.
class SessionState {
  SessionState._();
  static final SessionState I = SessionState._();

  bool running = false;
  bool paused = false;
  bool enforced = false;      // enforced mode = parent-scan exit only
  int totalSeconds = 25 * 60; // period length
  int elapsed = 0;

  int get remaining => (totalSeconds - elapsed).clamp(0, totalSeconds);
  double get progress => totalSeconds == 0 ? 0 : elapsed / totalSeconds;

  void tick() { if (running && !paused && elapsed < totalSeconds) elapsed++; }
  void start(int minutes, {required bool enforced}) {
    totalSeconds = minutes * 60; elapsed = 0; paused = false;
    running = true; this.enforced = enforced;
  }
}
