import "package:equatable/equatable.dart";

abstract class SOAEvent extends Equatable {
  const SOAEvent();

  @override
  List<Object?> get props => [];
}

class GetSOADetailsEvent extends SOAEvent {
  final String? contractNo;
  final String? empCode;
  final String? date;
  const GetSOADetailsEvent({this.contractNo, this.empCode, this.date});
  @override
  List<Object?> get props => [contractNo, empCode, date];
}
