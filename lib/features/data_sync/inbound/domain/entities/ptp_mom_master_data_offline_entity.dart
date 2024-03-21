import "package:equatable/equatable.dart";

class PTPMOMMasterDataOfflineEntity with EquatableMixin {
  final List<DispositionDataOfflineModelEntity> dispositionDataEntity;

  PTPMOMMasterDataOfflineEntity(this.dispositionDataEntity);

  @override
  List<Object?> get props => [
        dispositionDataEntity,
      ];
}

class DispositionDataOfflineModelEntity with EquatableMixin {
  final String name;
  final String actionCode;
  final List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity;

  DispositionDataOfflineModelEntity(
      this.name, this.actionCode, this.subDispositionDataEntity);

  @override
  List<Object?> get props => [name, actionCode, subDispositionDataEntity];

// DispositionDataOfflineModelEntity copyWith() {
//   return DispositionDataOfflineModelEntity(
//     name,
//     actionCode,
//     subDispositionDataEntity.map((e) => e.copyWith()).toList(),
//   );
// }
}

class SubDispositionDataOfflineModelEntity with EquatableMixin {
  final String name;
  final String actionCode;
  final String contactMode;
  final int autoFollowupDays;
  final bool autoFollowupUnpaid;
  final bool autoFollowupMonthEnd;
  final bool enableSupervisorFlag;

  SubDispositionDataOfflineModelEntity(
    this.name,
    this.actionCode,
    this.contactMode,
    this.autoFollowupDays,
    this.autoFollowupMonthEnd,
    this.autoFollowupUnpaid,
    this.enableSupervisorFlag,
  );

  @override
  List<Object?> get props => [
        name,
        actionCode,
        contactMode,
        autoFollowupDays,
        autoFollowupMonthEnd,
        autoFollowupUnpaid,
        enableSupervisorFlag,
      ];

// SubDispositionDataOfflineModelEntity copyWith() {
//   return SubDispositionDataOfflineModelEntity(
//       name,
//       actionCode,
//       contactMode,
//       autoFollowupDays,
//       autoFollowupMonthEnd,
//       autoFollowupUnpaid,
//       enableSupervisorFlag);
// }
}
