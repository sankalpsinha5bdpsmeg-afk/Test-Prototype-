import 'package:flutter/material.dart';

const kFocusTracks = ['Lofi rain', 'Brown noise', 'Piano', 'Silence'];

void showFocusMusicSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Padding(padding: EdgeInsets.all(16),
  child: Text('Focus music',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
),
           Weight: FontWeight.w900))),
        ...kFocusTracks.map((t) => ListTile(
              leading: const Icon(Icons.music_note_rounded),
              title: Text(t),
              trailing: Radio<String>(value: t, groupValue: 'Lofi rain',
                  onChanged: (_) => Navigator.pop(context)),
              onTap: () => Navigator.pop(context), // wire to audio service
            )),
        const SizedBox(height: 12),
      ]),
    ),
  );
}
