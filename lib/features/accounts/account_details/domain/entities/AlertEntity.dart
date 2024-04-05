import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../../../core/collection_enums.dart";

class AlertEntity extends Equatable {
  String alertTitle;
  IconData? prefixIcon ;
  IconData? suffixIcon;


  AlertEntity(
      {
        required this.alertTitle, IconData? prefixIcon, IconData? suffixIcon,
      });

  AlertEntity copyWith(
      {
        String? title,
        IconData? prefixIcon,
        IconData? suffixIcon,

      }) {
    return AlertEntity(
        alertTitle: title ?? alertTitle,
        prefixIcon: this.prefixIcon,
        suffixIcon: this.suffixIcon);
  }

  @override
  List<Object?> get props => [alertTitle, prefixIcon, suffixIcon];
}
