import 'package:material_ui/material_ui.dart';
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
        onDetect: (capture) {
          final code = capture.barcodes.firstOrNull?.rawValue;
          if (code != null && code.startsWith('rio://exit')) {
            Navigator.pop(context, code);
          }
        },
      ),
    );
  }
}
