part of "more_bloc.dart";

enum MoreStatus {
  initial,
  resetUserInfo,
}

final class MoreDataState extends Equatable {
  MoreDataState({this.moreStatus});
  final MoreStatus? moreStatus;

  @override
  List<Object?> get props => [moreStatus];
}
