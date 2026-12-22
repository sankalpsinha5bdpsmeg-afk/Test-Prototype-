import 'package:material_ui/material_ui.dart';
import 'core/theme/app_colors.dart';
import 'screens/dashboard_screen.dart';
import 'screens/emergency_stop_screen.dart';
import 'screens/exit_qr_screen.dart';
import 'screens/qr_scanner_screen.dart';

void main() {
  runApp(const RioApp());
}

class RioApp extends StatelessWidget {
  const RioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.navyPrimary,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.focusMint,
          secondary: AppColors.focusMint,
          surface: AppColors.navySurface,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const DashboardScreen(),
        '/stop': (_) => const EmergencyStopScreen(),
        '/exit-qr': (_) => const ExitQrScreen(),
        '/scan': (_) => const QrScannerScreen(),
      },
    );
  }
}
