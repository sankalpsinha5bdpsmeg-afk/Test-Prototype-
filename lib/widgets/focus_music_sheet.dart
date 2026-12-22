import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';

class FocusMusicSheet extends StatelessWidget {
  const FocusMusicSheet({super.key});

  static const List<String> tracks = [
    'Deep Focus',
    'Rain Sounds',
    'Lo-Fi Beats',
    'Brown Noise',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.navySurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Focus sounds',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 18)),
          const SizedBox(height: 12),
          ...tracks.map((t) => ListTile(
                leading: const Icon(Icons.music_note_rounded,
                    color: AppColors.focusMint),
                title: Text(t, style: const TextStyle(color: Colors.white)),
                onTap: () {
                  // TODO: hook up audioplayers here
                  Navigator.pop(context, t);
                },
              )),
        ],
      ),
    );
  }
}
