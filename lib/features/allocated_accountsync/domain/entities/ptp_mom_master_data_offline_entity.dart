import "package:equatable/equatable.dart";

class PTPMOMMasterDataOfflineEntity with EquatableMixin {
  final List<DispositionDataOfflineModelEntity> dispositionDataEntity;
  final List<PersonContactedDataOfflineModelEntity> personContactedDataEntity;
  final List<PersonContactedDataOfflineModelEntity> vehicleWithDataEntity;

  PTPMOMMasterDataOfflineEntity(this.dispositionDataEntity,
      this.personContactedDataEntity, this.vehicleWithDataEntity);

  @override
  List<Object?> get props =>
      [dispositionDataEntity, personContactedDataEntity, vehicleWithDataEntity];
}

class DispositionDataOfflineModelEntity with EquatableMixin {
  final String name;
  final List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity;

  DispositionDataOfflineModelEntity(this.name, this.subDispositionDataEntity);

  @override
  List<Object?> get props => [name, subDispositionDataEntity];
}

class SubDispositionDataOfflineModelEntity with EquatableMixin {
  final String name;
  final String contactMode;

  SubDispositionDataOfflineModelEntity(this.name, this.contactMode);
  @override
  List<Object?> get props => [name, contactMode];
}

class PersonContactedDataOfflineModelEntity with EquatableMixin {
  final String name;

  PersonContactedDataOfflineModelEntity(this.name);
  @override
  // TODO: implement props
  List<Object?> get props => [name];
}
