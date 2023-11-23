import "package:equatable/equatable.dart";

class PTPMOMConfigCollectionsDataEntity with EquatableMixin {
  final List<ConfigurationsDataEntity>? configDataEntity;
  final List<ConfigurationsDataCommonEntity>? vehicleWithDataEntity;
  final List<ConfigurationsDataCommonEntity>? proofOfVisitDataEntity;
  final List<ConfigurationsDataCommonEntity>? personContactedDataEntity;

  PTPMOMConfigCollectionsDataEntity({
      this.configDataEntity,
      this.vehicleWithDataEntity,
      this.proofOfVisitDataEntity,
      this.personContactedDataEntity});

  @override
  List<Object?> get props => [
        configDataEntity,
        vehicleWithDataEntity,
        proofOfVisitDataEntity,
        personContactedDataEntity
      ];
}

class ConfigurationsDataEntity with EquatableMixin {
  final String ConfigName;
  final List<String>? configListEntity;

  ConfigurationsDataEntity(this.ConfigName, this.configListEntity);

  @override
  List<Object?> get props => [ConfigName, configListEntity];
}

class ConfigurationsDataCommonEntity with EquatableMixin {
  final String? name;

  ConfigurationsDataCommonEntity(this.name);

  @override
  List<Object?> get props => [name];
}
