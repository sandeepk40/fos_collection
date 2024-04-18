import "dart:io";

import "package:battery_plus/battery_plus.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../domain/repository/battery_manager.dart";
import "package:device_info_plus/device_info_plus.dart";

class BatteryManagerImpl implements BatteryManager {
  final Battery _battery;

  BatteryManagerImpl({Battery? battery}) : _battery = battery ?? Battery();

  @override
  Future<BatteryLevelStatus> get getBatteryStatus async {
    if (Platform.isIOS) {
      final deviceInfo = DeviceInfoPlugin();
      final iosInfo = await deviceInfo.iosInfo;
      if (!iosInfo.isPhysicalDevice) {
        return BatteryLevelStatus.healthy;
      }
    }

    int level = await _battery.batteryLevel;
    if (level <= kDangerLowBatteryLevel) {
      return BatteryLevelStatus.danger;
    } else if (level <= kWarningLowBatteryLevel) {
      return BatteryLevelStatus.warning;
    }
    return BatteryLevelStatus.healthy;
  }
}
