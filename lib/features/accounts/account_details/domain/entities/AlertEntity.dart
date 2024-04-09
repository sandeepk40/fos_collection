import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../../../core/collection_enums.dart";

class AlertEntity extends Equatable {
  String alertTitle;
  IconData? prefixIcon;
  IconData? suffixIcon;
  bool? status;
  String? date;
  double? amount;
  AlertType? alertType;
  NachStatus? nachCurrentStatusTypes;
  String? clusterId;
  String? hpaNumber;

  AlertEntity({
    required this.alertTitle,
    IconData? prefixIcon,
    IconData? suffixIcon,
    bool? status,
    String? date,
    double? amount,
    AlertType? alertType,
    NachStatus? nachCurrentStatusTypes,
    String? clusterId,
    String? hpaNumber,
  });

  AlertEntity copyWith({
    String? title,
    IconData? prefixIcon,
    IconData? suffixIcon,
    bool? status,
    String? date,
    double? amount,
    AlertType? alertType,
    NachStatus? nachCurrentStatusTypes,
    String? clusterId,
    String? hpaNumber,
  }) {
    return AlertEntity(
        alertTitle: title ?? alertTitle,
        prefixIcon: this.prefixIcon,
        suffixIcon: this.suffixIcon,
        status: this.status,
        date: this.date,
        amount: this.amount,
        alertType: this.alertType,
        nachCurrentStatusTypes: this.nachCurrentStatusTypes,
        clusterId: this.clusterId,
        hpaNumber: this.hpaNumber);
  }

  @override
  List<Object?> get props => [
        alertTitle,
        prefixIcon,
        suffixIcon,
        status,
        date,
        amount,
        alertType,
        nachCurrentStatusTypes,
        clusterId,
        hpaNumber
      ];
}
