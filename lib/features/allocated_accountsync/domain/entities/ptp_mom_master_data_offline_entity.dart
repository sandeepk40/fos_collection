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
