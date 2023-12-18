import "package:flutter/material.dart";

extension ShowSnackBarView on BuildContext {
  void showSnackBarView(String data, {Key? key}) {
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(
      key: key,
      content: Text(data),
    ));
  }
}
