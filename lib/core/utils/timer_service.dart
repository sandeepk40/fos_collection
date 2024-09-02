import "dart:async";
import "package:flutter/cupertino.dart";

class TimerService {
  Timer? _timer;

  void startTimer(Function() onApiCallforStatus, int timeForApiPeriodicCall) {
    if (_timer != null && _timer!.isActive) {
      debugPrint("Timer already running. Cancelling existing timer.");
      _timer!.cancel();
    }

    _timer = Timer.periodic(Duration(seconds: timeForApiPeriodicCall), (_) {
      onApiCallforStatus();
    });
  }

  void cancelTimer() {
    if (_timer != null) {
      debugPrint("Cancelling timer...");
      _timer!.cancel();
      _timer = null;
      debugPrint("Timer cancelled.");
    } else {
      debugPrint("No active timer to cancel.");
    }
  }

  bool isActiveTimerStatus() {
    return _timer?.isActive ?? false;
  }
}
