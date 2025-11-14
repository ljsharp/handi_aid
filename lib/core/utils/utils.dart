import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_beep_plus/flutter_beep_plus.dart';
import 'package:vibration/vibration.dart';

class Utils {
  static Future<void> vibrate({bool success = true}) async {
    final flutterBeepPlusPlugin = FlutterBeepPlus();

    if (success) {
      flutterBeepPlusPlugin.playSysSound(AndroidSoundID.TONE_PROP_BEEP);
      if ((await Vibration.hasVibrator())) {
        Vibration.vibrate(duration: 150);
      }
    } else {
      flutterBeepPlusPlugin.playSysSound(AndroidSoundID.TONE_SUP_ERROR);
      if ((await Vibration.hasVibrator())) {
        Vibration.vibrate(pattern: [0, 200, 100, 200]); // buzz-buzz
      }
    }
  }
}
