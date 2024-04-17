enum BatteryLevelStatus { healthy, warning, danger }

abstract class BatteryManager {
  Future<BatteryLevelStatus> get getBatteryStatus;
}
