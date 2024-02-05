import "package:equatable/equatable.dart";

class RollRateEntity with EquatableMixin {
  final String parameter;
  final double noOfContracts;
  final String ageing;
  final String percentage;

  RollRateEntity(
      {required this.parameter,
      required this.noOfContracts,
      required this.ageing,
      required this.percentage});

  RollRateEntity copyWith(
      {String? parameter,
      double? noOfContracts,
      String? ageing,
      String? percentage}) {
    return RollRateEntity(
        parameter: parameter ?? this.parameter,
        noOfContracts: noOfContracts ?? this.noOfContracts,
        ageing: ageing ?? this.ageing,
        percentage: percentage ?? this.percentage);
  }

  @override
  List<Object?> get props => [parameter, noOfContracts, ageing, percentage];
}
