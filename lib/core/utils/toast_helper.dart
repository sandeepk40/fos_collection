import "package:fluttertoast/fluttertoast.dart";

class ToastHelper {
  static void showToastMessage({required String message}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
    );
  }
}
