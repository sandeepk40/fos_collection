import "package:equatable/equatable.dart";

class RollRateEntity with EquatableMixin {
  List<RollRateDataEntity>? rollRateDataEntity;

  RollRateEntity({this.rollRateDataEntity});
  RollRateEntity copyWith({List<RollRateDataEntity>? rollRateDataEntity}) {
    return RollRateEntity(
        rollRateDataEntity: rollRateDataEntity ?? this.rollRateDataEntity);
  }

  @override
  List<Object?> get props => [rollRateDataEntity];
}

class RollRateDataEntity with EquatableMixin {
  String? parameter;
  double? noOfContracts;
  String? ageing;
  String? percentage;
  RollRateDataEntity(
      {this.parameter, this.noOfContracts, this.ageing, this.percentage});

  RollRateDataEntity copyWith(
      {String? parameter,
      double? noOfContracts,
      String? ageing,
      String? percentage}) {
    return RollRateDataEntity(
        parameter: parameter ?? this.parameter,
        noOfContracts: noOfContracts ?? this.noOfContracts,
        ageing: ageing ?? this.ageing,
        percentage: percentage ?? this.percentage);
  }

  @override
  List<Object?> get props => [parameter, noOfContracts, ageing, percentage];
}
