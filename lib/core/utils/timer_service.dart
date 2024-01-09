import "dart:async";

class TimerService {
  late Timer _timer;

  void startTimer(Function() onApiCallforStatus, int timeForApiPeriodicCall) {
    _timer = Timer.periodic(Duration(seconds: timeForApiPeriodicCall), (_) {
      onApiCallforStatus();
    });
  }

  void cancelTimer() {
    _timer.cancel();
  }

  bool isActiveTimerStatus() {
    return _timer != null ? _timer.isActive : false;
  }
}
