import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";

import "../../domain/entities/record_ptp_entity.dart";

@immutable
abstract class PaymentLinkState extends Equatable {
  const PaymentLinkState();
}

class PaymentLinkDataState {
  RecordPtpEntity? recordPtpEntity;
  Key? key;
  bool? isSubmitEnable;
  bool? showLoader;
  bool? showInfoView;
  RecordPtpAlert? recordPtpMomAlert;

  PaymentLinkDataState copyWith({
    Key? key,
    RecordPtpEntity? ptpEntity,
    bool? isSubmitEnable,
    bool? showLoader,
    RecordPtpAlert? recordPtpMomAlert,
    bool? showInfoView,
  }) {
    return PaymentLinkDataState(
      key: key,
      recordPtpEntity: ptpEntity ?? this.recordPtpEntity,
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
      showLoader: showLoader ?? this.showLoader,
      recordPtpMomAlert: recordPtpMomAlert ?? this.recordPtpMomAlert,
      showInfoView: showInfoView ?? this.showInfoView
    );
  }

  PaymentLinkDataState(
      {this.key,
      this.recordPtpEntity,
      this.isSubmitEnable,
      this.showLoader,
      this.recordPtpMomAlert, this.showInfoView});

  @override
  List<Object?> get props =>
      [key, recordPtpEntity, isSubmitEnable, showLoader, recordPtpMomAlert, showInfoView];
}
