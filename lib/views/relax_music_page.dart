import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../data/models/sound_model.dart';
import '../data/repositories/sound_repository.dart';
import '../widgets/sound_card.dart';

class RelaxMusicPage extends StatefulWidget {
  const RelaxMusicPage({super.key});

  @override
  State<RelaxMusicPage> createState() => _RelaxMusicPageState();
}

class _RelaxMusicPageState extends State<RelaxMusicPage> {
  final SoundRepository _repo = SoundRepository();
  final AudioPlayer _player = AudioPlayer();
  List<Sound> sounds = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadSounds();
  }

  Future<void> _loadSounds() async {
    final data = await _repo.getRelaxSounds();
    setState(() {
      sounds = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎵 Música de relajación")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: sounds.length,
              itemBuilder: (context, i) {
                final s = sounds[i];
                return SoundCard(
                  sound: s,
                  onPlay: () async {
                    await _player.stop();
                    await _player.play(UrlSource(s.previewMp3));
                  },
                );
              },
            ),
    );
  }
}
