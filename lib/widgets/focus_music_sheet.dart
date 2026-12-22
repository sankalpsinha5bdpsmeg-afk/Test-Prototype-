import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class FocusMusicSheet extends StatelessWidget {
  const FocusMusicSheet({super.key});

  static const _tracks = [
    (Icons.forest_rounded, 'Rainforest'),
    (Icons.water_drop_rounded, 'Ocean waves'),
    (Icons.nights_stay_rounded, 'Night ambience'),
    (Icons.grain_rounded, 'White noise'),
    (Icons.piano_rounded, 'Lo-fi piano'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment:
        CrossAxisAlignment.start, children: [
      const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Focus music',
            style: TextStyle(
                color: Colors.white,
                fontSize: 16, fontWeight: FontWeight.w900)),
      ),
      ..._
      ..._tracks.map((t) => ListTile(
            leading: Icon(t.$1, color: AppColors.focusMint),
            title: Text(t.$2,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600)),
            trailing: const Icon(Icons.play_circle_fill_rounded,
                color: Colors.white24),
            onTap: () {}, // hook your audio player here
          )),
      const SizedBox(height: 12),
    ]);
  }
}
