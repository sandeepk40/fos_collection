import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../../../core/collection_enums.dart";

class AccountDetailsAlertEntity with EquatableMixin {
  AccountDetailsAlertEntity(
      {this.status,
      this.date,
      this.amount,
      this.nachCurrentStatusTypes,
      this.clusterId,
      this.hpaNumber,
      required this.alertType});

  final bool? status;
  final String? date;
  final double? amount;
  final AlertType alertType;
  final NachCurrentStatusTypes? nachCurrentStatusTypes;
  final String? clusterId;
  final String? hpaNumber;

  AccountDetailsAlertEntity copyWith({
    bool? status,
    String? date,
    double? amount,
    NachCurrentStatusTypes? nachCurrentStatusTypes,
    String? clusterId,
    String? hpaNumber,
    AlertType? alertType,
  }) {
    return AccountDetailsAlertEntity(
        status: status ?? this.status,
        date: date ?? this.date,
        amount: amount ?? this.amount,
        nachCurrentStatusTypes:
            nachCurrentStatusTypes ?? this.nachCurrentStatusTypes,
        clusterId: clusterId ?? this.clusterId,
        hpaNumber: hpaNumber ?? this.hpaNumber,
        alertType: alertType ?? this.alertType);
  }

  @override
  List<Object?> get props => [
        status,
        date,
        amount,
        nachCurrentStatusTypes,
        clusterId,
        hpaNumber,
        alertType
      ];
}
