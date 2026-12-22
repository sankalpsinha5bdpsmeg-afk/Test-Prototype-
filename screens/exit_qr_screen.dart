
### `screens/exit_qr_screen.dart` — unique one-time QR

```dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/theme/app_colors.dart';
import 'qr_scanner_screen.dart';
import '../models/session_state.dart';

class ExitQrScreen extends StatefulWidget {
  const ExitQrScreen({super.key});
  @override
  State<ExitQrScreen> createState() => _ExitQrScreenState();
}

class _ExitQrScreenState extends State<ExitQrScreen> {
  late final String _token;

  @override
  void initState() {
    super.initState();
    // One-time token; expires in 2 minutes (verify on scanner side).
    final code = Random.secure().nextInt(1 << 32).toRadixString(36);
    _token = 'rio://exit?token=code&exp={DateTime.now().millisecondsSinceEpoch + 120000}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navyPrimary,
      body: SafeArea(
        child: Column(children: [
          const SizedBox(height: 24),
          const Text('Ask a parent to scan this',
              style: TextStyle(
                  color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text('The session stops only when this code is scanned\nby the parent\u2019s device running Rio.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withOpacity(0.7))),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: QrImageView(data: _token, size: 220,
                eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square, color: AppColors.navyPrimary),
                dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: AppColors.navyPrimary)),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity, height: 56,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.focusMint,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                // Parent's device: open scanner. On a single device you can
                // also show this screen there by entering pairing code.
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const QrScannerScreen(),
                )),
                icon: const Icon(Icons.qr_code_scanner_rounded,
                    color: AppColors.navyPrimary),
                label: const Text('I am the parent — scan',
                    style: TextStyle(
                        color: AppColors.navyPrimary,
                        fontWeight: FontWeight.w900)),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
