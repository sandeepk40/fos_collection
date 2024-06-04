import "package:equatable/equatable.dart";

import "../../../../pis_details/domain/entities/pis_details_entity.dart";
import "../../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class RectifyPisEntity extends Equatable {
  RectifyPisEntity copyWith({
    UnBatchedPaymentEntity? unBatchedPaymentEntity,
    List<PISDetailsEntity>? pisDetailsEntityList,
  }) {
    return RectifyPisEntity(
      unBatchedPaymentEntity:
          unBatchedPaymentEntity ?? this.unBatchedPaymentEntity,
      pisDetailsEntityList: pisDetailsEntityList ?? this.pisDetailsEntityList,
    );
  }

  final UnBatchedPaymentEntity? unBatchedPaymentEntity;
  final List<PISDetailsEntity>? pisDetailsEntityList;

  RectifyPisEntity({
    this.unBatchedPaymentEntity,
    this.pisDetailsEntityList,
  });

  @override
  List<Object?> get props => [
        unBatchedPaymentEntity,
        pisDetailsEntityList,
      ];
}
