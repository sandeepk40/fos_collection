import 'package:flutter/material.dart';

extension ShowSnackBarView on BuildContext{

  void showSnackBarView(String data){
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(
      content: Text(data),
    ));
  }

}