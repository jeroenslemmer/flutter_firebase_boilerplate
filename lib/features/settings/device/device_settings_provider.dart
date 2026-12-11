import 'package:flutter_riverpod/legacy.dart';
import 'device_settings.dart';

final deviceSettingsProvider =
    StateProvider<DeviceSettings>((ref) {
  return const DeviceSettings();
});