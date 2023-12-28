import "package:equatable/equatable.dart";

abstract class SOAEvent extends Equatable {
  const SOAEvent();

  @override
  List<Object?> get props => [];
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
