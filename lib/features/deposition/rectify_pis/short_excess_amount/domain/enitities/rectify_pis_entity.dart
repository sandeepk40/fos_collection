import "package:equatable/equatable.dart";

import "../../../../pis_details/domain/entities/pis_details_entity.dart";
import "../../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class RectifyPisEntity extends Equatable {
  RectifyPisEntity copyWith({
    UnBatchedPaymentEntity? unBatchedPaymentEntity,
    List<PISDetailsEntity>? pisDetailsEntityList,
    List<ReceiptDataEntity>? currentPisReceiptsEntity,
  }) {
    return RectifyPisEntity(
        unBatchedPaymentEntity:
            unBatchedPaymentEntity ?? this.unBatchedPaymentEntity,
        pisDetailsEntityList: pisDetailsEntityList ?? this.pisDetailsEntityList,
        currentPisReceiptsEntity:
            currentPisReceiptsEntity ?? this.currentPisReceiptsEntity);
  }

  final UnBatchedPaymentEntity? unBatchedPaymentEntity;
  final List<PISDetailsEntity>? pisDetailsEntityList;
  List<ReceiptDataEntity> currentPisReceiptsEntity;

  RectifyPisEntity({
    this.unBatchedPaymentEntity,
    this.pisDetailsEntityList,
    this.currentPisReceiptsEntity = const [],
  });

  @override
  List<Object?> get props => [
        unBatchedPaymentEntity,
        pisDetailsEntityList,
        currentPisReceiptsEntity,
      ];
}
