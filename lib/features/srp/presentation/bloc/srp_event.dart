part of "srp_bloc.dart";

abstract class SrpEvent extends Equatable {
  const SrpEvent();
  @override
  List<Object> get props => [];
}

class SRPInitialEvent extends SrpEvent {
  const SRPInitialEvent();
}
