import "package:equatable/equatable.dart";

abstract class SOAEvent extends Equatable {
  const SOAEvent();

  @override
  List<Object?> get props => [];
}

class SetUpSOAEvent extends SOAEvent {
  final String contractType;
  final String contractNo;
  final String empCode;
  const SetUpSOAEvent(
      {required this.contractType,
      required this.contractNo,
      required this.empCode});
  @override
  List<Object?> get props => [contractType, contractNo, empCode];
}

class GetSOADetailsEvent extends SOAEvent {
  final String? contractNo;
  final String? empCode;
  const GetSOADetailsEvent({this.contractNo, this.empCode});
  @override
  List<Object?> get props => [contractNo, empCode];
}

class NoContractExitEvent extends SOAEvent {
  const NoContractExitEvent();

  @override
  List<Object?> get props => [];
}
