import "package:equatable/equatable.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

import "../../../pis_details/domain/entities/pis_details_entity.dart";

class DepositionEntity extends Equatable {
  final UnBatchedPaymentEntity? unBatchedPaymentEntity;
  final PISDetailsEntity? rejectedPisDetailsEntity;

  DepositionEntity(
      {this.unBatchedPaymentEntity, this.rejectedPisDetailsEntity});

  DepositionEntity copyWith({
    UnBatchedPaymentEntity? unBatchedPaymentEntity,
    PISDetailsEntity? rejectedPisDetailsEntity,
  }) {
    return DepositionEntity(
      unBatchedPaymentEntity:
          unBatchedPaymentEntity ?? this.unBatchedPaymentEntity,
      rejectedPisDetailsEntity:
          rejectedPisDetailsEntity ?? this.rejectedPisDetailsEntity,
    );
  }

  @override
  List<Object?> get props => [
        unBatchedPaymentEntity,
        rejectedPisDetailsEntity,
      ];
}
