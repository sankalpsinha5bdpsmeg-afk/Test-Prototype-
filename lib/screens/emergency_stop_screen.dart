import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';

class EmergencyStopScreen extends StatefulWidget {
  const EmergencyStopScreen({super.key});
  @override
  State<EmergencyStopScreen> createState() => _EmergencyStopScreenState();
}

class _EmergencyStopScreenState extends State<EmergencyStopScreen> {
  int _countdown = 5; // ad runs 5s before skip unlocks
  bool _adDone = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_countdown > 0) {
        setState(() => _countdown--);
      } else {
        _timer?.cancel();
        setState(() => _adDone = true);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navyPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning_amber_rounded,
                  color: Color(0xFFFF5A5F), size: 64),
              const SizedBox(height: 16),
              const Text('Emergency stop',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 24, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              const Text(
                'Watch the sponsor message to continue.\nStopping early breaks your streak!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 32),
              // Fake ad card
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.navySurface,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Text(
                  _adDone ? '✅ Ad complete' : 'Sponsor message — $_countdown s',
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(height: 32),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: _adDone
                      ? AppColors.focusMint
                      : Colors.white12,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed:
                    _adDone ? () => Navigator.pushNamed(context, '/exit-qr') : null,
                child: Text(
                  _adDone
                      ? 'Continue to exit'
                      : 'Please wait… ($_countdown)',
                  style: TextStyle(
                      color: _adDone
                          ? AppColors.navyPrimary
                          : Colors.white38,
                      fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go back to session',
                    style: TextStyle(color: Colors.white54)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
