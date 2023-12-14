import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";

import "../../domain/entities/record_ptp_entity.dart";

@immutable
abstract class PaymentLinkState extends Equatable {
  const PaymentLinkState();
}

class PaymentLinkDataState {
  RecordPtpEntity? recordPtpEntity;
  Key? key;
  bool? isSubmitEnable;

  PaymentLinkDataState copyWith({
    Key? key,
    RecordPtpEntity? ptpEntity,
    bool? isSubmitEnable,
  }) {
    return PaymentLinkDataState(
      key: key,
      recordPtpEntity: ptpEntity ?? this.recordPtpEntity,
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
    );
  }

  PaymentLinkDataState(
      {this.key, this.recordPtpEntity, this.isSubmitEnable = false});

  @override
  List<Object?> get props => [key, recordPtpEntity, isSubmitEnable];
}
