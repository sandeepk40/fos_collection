import "package:equatable/equatable.dart";
import "unbatched_payment_entity.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../pis_details/domain/entities/pis_details_entity.dart";

class DepositionEntity extends Equatable {
  final UnBatchedPaymentEntity? unBatchedPaymentEntity;
  final PISDetailsEntity? rejectedPisDetailsEntity;
  DepositionNavigatePage? navigateTo;

  DepositionEntity(
      {this.unBatchedPaymentEntity,
      this.rejectedPisDetailsEntity,
      this.navigateTo});

  DepositionEntity copyWith(
      {UnBatchedPaymentEntity? unBatchedPaymentEntity,
      PISDetailsEntity? rejectedPisDetailsEntity,
      DepositionNavigatePage? navigateTo}) {
    return DepositionEntity(
        unBatchedPaymentEntity:
            unBatchedPaymentEntity ?? this.unBatchedPaymentEntity,
        rejectedPisDetailsEntity:
            rejectedPisDetailsEntity ?? this.rejectedPisDetailsEntity,
        navigateTo: navigateTo ?? this.navigateTo);
  }

  @override
  List<Object?> get props =>
      [unBatchedPaymentEntity, rejectedPisDetailsEntity, navigateTo];
}
