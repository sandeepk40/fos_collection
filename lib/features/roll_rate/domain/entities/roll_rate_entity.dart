import "package:equatable/equatable.dart";

class RollRateEntity with EquatableMixin {
  final String parameter;
  final int noOfContracts;
  final String ageing;
  final double percentage;

  RollRateEntity(
      {required this.parameter,
      required this.noOfContracts,
      required this.ageing,
      required this.percentage});

  RollRateEntity copyWith(
      {String? parameter,
      int? noOfContracts,
      String? ageing,
      double? percentage}) {
    return RollRateEntity(
        parameter: parameter ?? this.parameter,
        noOfContracts: noOfContracts ?? this.noOfContracts,
        ageing: ageing ?? this.ageing,
        percentage: percentage ?? this.percentage);
  }

  @override
  List<Object?> get props => [parameter, noOfContracts, ageing, percentage];
}
