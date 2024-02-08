import "package:equatable/equatable.dart";

class RollRateEntity with EquatableMixin {
  final String parameter;
  final int noOfContracts;
  final String ageing;
  late double percentage;

  RollRateEntity(
      {required this.parameter,
      required this.noOfContracts,
      required this.ageing,
      required this.percentage});

  @override
  List<Object?> get props => [parameter, noOfContracts, ageing, percentage];
}
