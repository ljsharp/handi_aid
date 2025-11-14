import 'package:vibration/vibration.dart';

class HapticUtil {
  static Future<void> light() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(duration: 30);
    }
  }

  static Future<void> medium() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(duration: 60);
    }
  }

  static Future<void> heavy() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(duration: 100);
    }
  }
}
