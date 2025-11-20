import 'package:flutter/material.dart';
import '../data/models/sound_model.dart';

class SoundCard extends StatelessWidget {
  final Sound sound;
  final VoidCallback onPlay;

  const SoundCard({super.key, required this.sound, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: const Icon(Icons.music_note, color: Colors.deepOrange),
        title: Text(sound.name),
        subtitle: Text("Licencia: ${sound.license}"),
        trailing: IconButton(
          icon: const Icon(Icons.play_arrow, color: Colors.blueAccent),
          onPressed: onPlay,
        ),
        onTap: onPlay,
      ),
    );
  }
}
