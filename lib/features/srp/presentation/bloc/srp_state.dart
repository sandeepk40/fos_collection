part of "srp_bloc.dart";

abstract class SrpState extends Equatable {
  const SrpState();
}

class SrpInitial extends SrpState {
  @override
  List<Object> get props => [];
}
