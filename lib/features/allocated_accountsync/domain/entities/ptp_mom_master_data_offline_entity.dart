import "package:equatable/equatable.dart";

class PTPMOMMasterDataOfflineEntity with EquatableMixin {
  final List<DispositionDataOfflineModelEntity> dispositionDataEntity;
  final List<PTPMOMCommonDataOfflineModelEntity> personContactedDataEntity;
  final List<PTPMOMCommonDataOfflineModelEntity> vehicleWithDataEntity;
  final List<PTPMOMCommonDataOfflineModelEntity> proofOfVisitDataEntity;

  PTPMOMMasterDataOfflineEntity(
      this.dispositionDataEntity,
      this.personContactedDataEntity,
      this.vehicleWithDataEntity,
      this.proofOfVisitDataEntity);

  @override
  List<Object?> get props => [
        dispositionDataEntity,
        personContactedDataEntity,
        vehicleWithDataEntity,
        proofOfVisitDataEntity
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
}

class SubDispositionDataOfflineModelEntity with EquatableMixin {
  final String name;
  final String actionCode;
  final String contactMode;

  SubDispositionDataOfflineModelEntity(
      this.name, this.actionCode, this.contactMode);
  @override
  List<Object?> get props => [name, actionCode, contactMode];
}

class PTPMOMCommonDataOfflineModelEntity with EquatableMixin {
  final String name;

  PTPMOMCommonDataOfflineModelEntity(this.name);
  @override
  List<Object?> get props => [name];
}
