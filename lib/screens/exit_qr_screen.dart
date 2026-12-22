import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/theme/app_colors.dart';

class ExitQrScreen extends StatelessWidget {
  const ExitQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Token changes per session in a real app
    const token = 'rio://exit?token=abc123&child=you';
    return Scaffold(
      backgroundColor: AppColors.navyPrimary,
      body: SafeArea(
        child: Center(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Show this code to your guardian',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              const Text('Scanning it unlocks your device.',
                  style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: QrImageView(
                  data: token,
                  size: 220,
                  backgroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              TextButton(
                onPressed: () => Navigator.popUntil(
                    context, (r) => r.isFirst),
                child: const Text('Back to home',
                    style: TextStyle(color: Colors.white54)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
