import '../models/sound_model.dart';
import '../services/freesound_service.dart';

class SoundRepository {
  final FreesoundService _service = FreesoundService();

  Future<List<Sound>> getRelaxSounds() async {
    final results = await _service.searchSounds("relaxing music");
    return results.map<Sound>((json) => Sound.fromJson(json)).toList();
  }
}
