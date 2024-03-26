import "package:equatable/equatable.dart";

class AllocatedAccountOfflineDataEntity with EquatableMixin {
  final int allocatedAccountsCounts;
  final int? totalCount;

  AllocatedAccountOfflineDataEntity(
      {required this.allocatedAccountsCounts, this.totalCount});

  @override
  List<Object?> get props => [allocatedAccountsCounts, totalCount];
}
