import 'package:audioplayers/audioplayers.dart';

class BarData {
  final String sound;

  const BarData(this.sound);

  void playSound() {
    final player = AudioPlayer();
    player.play(AssetSource(sound));
  }
}
