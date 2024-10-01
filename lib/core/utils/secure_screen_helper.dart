import "package:screen_protector/screen_protector.dart";

class SecureScreenHelper {
  static SecureScreenHelper? _instance;

  SecureScreenHelper._internal();

  static SecureScreenHelper get instance {
    if (_instance == null) {
      _instance = SecureScreenHelper._internal();
    }
    return _instance!;
  }

  void enable() {
    ScreenProtector.preventScreenshotOn();
  }

  void disable() {
    ScreenProtector.preventScreenshotOff();
  }
}
