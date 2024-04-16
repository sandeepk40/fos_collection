import "package:battery_plus/battery_plus.dart";

import '../../domain/repository/battery_manager.dart';

class BatteryManagerImpl implements BatteryManager {
  final Battery _battery;

  BatteryManagerImpl({Battery? battery}) : _battery = battery ?? Battery();

  @override
  Future<BatteryLevelStatus> get getBatteryStatus async {
    int level = await _battery.batteryLevel;
    if (level <= 10) {
      return BatteryLevelStatus.danger;
    } else if (level <= 20) {
      return BatteryLevelStatus.warning;
    }
    return BatteryLevelStatus.healthy;
  }
}
