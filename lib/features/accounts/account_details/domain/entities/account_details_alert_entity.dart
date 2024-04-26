import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../../../core/collection_enums.dart";
import "../../data/model/account_details_response_model.dart";

class AccountDetailsAlertEntity with EquatableMixin {
  AccountDetailsAlertEntity(
      {this.status,
      this.date,
      this.amount,
      this.nachCurrentStatusTypes,
      this.clusterId,
      this.hpaNumber,
      this.loanBankAccount,
      required this.alertType});

  final bool? status;
  final String? date;
  final double? amount;
  final AlertType alertType;
  final NachCurrentStatusTypes? nachCurrentStatusTypes;
  final String? clusterId;
  final String? hpaNumber;
  final LoanBankAccount? loanBankAccount;

  AccountDetailsAlertEntity copyWith({
    bool? status,
    String? date,
    double? amount,
    NachCurrentStatusTypes? nachCurrentStatusTypes,
    String? clusterId,
    String? hpaNumber,
    LoanBankAccount? loanBankAccount,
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
        loanBankAccount: loanBankAccount ?? this.loanBankAccount,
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
        loanBankAccount,
        alertType
      ];
}
