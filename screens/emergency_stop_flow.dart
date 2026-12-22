import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import 'ad_gate_screen.dart';
import 'exit_qr_screen.dart';

/// Emergency stop → free mode: watch ad → QR page → parent scans to stop.
class EmergencyStopFlow extends StatelessWidget {
  const EmergencyStopFlow({super.key, required this.enforced});
  final bool enforced;

  @override
  Widget build(BuildContext context) {
    return enforced
        ? const ExitQrScreen()                    // enforced: straight to QR
        : const AdGateScreen(next: ExitQrScreen); // free: ad first (5s skip)
  }
}
