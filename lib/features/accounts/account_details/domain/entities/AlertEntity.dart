import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../../../core/collection_enums.dart";

class AlertEntity with EquatableMixin {

  AlertEntity(this.status, this.date, this.amount, this.nachCurrentStatusTypes, this.clusterId, this.hpaNumber, {
  required this.alertTitle,
  required this.alertType});

  final String alertTitle;
  final bool? status;
  final String? date;
  final double? amount;
  final AlertType alertType;
  final NachCurrentStatusTypes? nachCurrentStatusTypes;
  final String? clusterId;
  final String? hpaNumber;



  AlertEntity copyWith({
    bool? status,
    String? date,
    double? amount,
    NachCurrentStatusTypes? nachCurrentStatusTypes,
    String? clusterId,
    String? hpaNumber,
    String? title,
    AlertType? alertType,
  }) {
   return AlertEntity(status ?? this.status, date ?? this.date, amount ?? this.amount,  nachCurrentStatusTypes ?? this.nachCurrentStatusTypes, clusterId ?? this.clusterId, hpaNumber ?? this.hpaNumber, alertTitle:  title ?? alertTitle, alertType: alertType ?? this.alertType);
  }

  @override
  List<Object?> get props => [
        status,
        date,
        amount,
        nachCurrentStatusTypes,
        clusterId,
        hpaNumber,
        alertTitle,
        alertType
      ];
}