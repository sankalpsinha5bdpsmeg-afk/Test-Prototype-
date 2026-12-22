import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../core/theme/app_colors.dart';

class QrScannerScreen extends StatelessWidget {
  const QrScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navyPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Scan exit code',
            style: TextStyle(color: Colors.white)),
      ),
      body: MobileScanner(
        onDetect: (capture code = capture.barcodes.firstOrNull?.rawValue;
          if (code != null && code.startsWith('rio://exit')) {
            // Valid exit token → unlock
            Navigator.pop(context, code);
          }
        },
      ),
    );
  }
}
