import 'package:flutter/services.dart';

/// Origen del arranque de la actividad, reportado por [MainActivity].
class LaunchService {
  LaunchService._();
  static final LaunchService _instance = LaunchService._();
  factory LaunchService() => _instance;

  static const MethodChannel _channel = MethodChannel('lightning_player/launch');

  bool launchedFromNotification = false;

  Future<void> init() async {
    try {
      final source = await _channel.invokeMethod<String>('launchSource');
      launchedFromNotification = source == 'notification';
    } catch (_) {
      launchedFromNotification = false;
    }
  }
}
