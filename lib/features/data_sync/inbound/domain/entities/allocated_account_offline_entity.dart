import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../accounts/account_details/domain/entities/payment_history_entity.dart";

class AllocatedAccountOfflineDataEntity with EquatableMixin {
  final int allocatedAccountsCounts;
  final int? totalCount;

  AllocatedAccountOfflineDataEntity(
      {required this.allocatedAccountsCounts, this.totalCount});

  @override
  List<Object?> get props => [allocatedAccountsCounts, totalCount];
}
