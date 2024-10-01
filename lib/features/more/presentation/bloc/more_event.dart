part of "more_bloc.dart";

sealed class MoreEvent extends Equatable {
  const MoreEvent();

  @override
  List<Object> get props => [];
}

final class ResetUserInfoEvent extends MoreEvent {}
