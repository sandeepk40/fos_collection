import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../../../core/collection_enums.dart";

class AlertEntity extends Equatable {
  String alertTitle;
  bool? status;
  String? date;
  double? amount;
  AlertType alertType;
  NachStatus? nachCurrentStatusTypes;
  String? clusterId;
  String? hpaNumber;

  AlertEntity({
    required this.alertTitle,
    bool? status,
    String? date,
    double? amount,
    required this.alertType,
    NachStatus? nachCurrentStatusTypes,
    String? clusterId,
    String? hpaNumber,
  });

  AlertEntity copyWith({
    String? title,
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
        status: status ?? this.status,
        date: date ?? this.date,
        amount: amount ?? this.amount,
        alertType: alertType ?? this.alertType,
        nachCurrentStatusTypes: nachCurrentStatusTypes ?? this.nachCurrentStatusTypes,
        clusterId: clusterId ??this.clusterId,
        hpaNumber: hpaNumber ?? this.hpaNumber);
  }

  @override
  List<Object?> get props => [
        alertTitle,
        status,
        date,
        amount,
        alertType,
        nachCurrentStatusTypes,
        clusterId,
        hpaNumber
      ];
}
