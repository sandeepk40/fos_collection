import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";

import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";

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
  final List<RestrictionType>? restriction;
  final RecordPtpStateStatus ptpMomState;

  PaymentLinkDataState copyWith({
    Key? key,
    RecordPtpEntity? ptpEntity,
    bool? isSubmitEnable,
    bool? showLoader,
    RecordPtpAlert? recordPtpMomAlert,
    bool? showInfoView,
    RecordPtpStateStatus? ptpMomState,
    List<RestrictionType>? restriction,
  }) {
    return PaymentLinkDataState(
        key: key ?? this.key,
        ptpMomState: ptpMomState ?? this.ptpMomState,
        recordPtpEntity: ptpEntity ?? this.recordPtpEntity,
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        showLoader: showLoader ?? this.showLoader,
        recordPtpMomAlert: recordPtpMomAlert ?? this.recordPtpMomAlert,
        showInfoView: showInfoView ?? this.showInfoView,
        restriction: restriction ?? this.restriction);
  }

  PaymentLinkDataState({
    this.ptpMomState = RecordPtpStateStatus.initial,
    this.key,
    this.recordPtpEntity,
    this.isSubmitEnable,
    this.showLoader,
    this.recordPtpMomAlert,
    this.showInfoView,
    this.restriction,
  });

  @override
  List<Object?> get props => [
        key,
        recordPtpEntity,
        isSubmitEnable,
        showLoader,
        recordPtpMomAlert,
        showInfoView,
        restriction,
        ptpMomState
      ];
}
