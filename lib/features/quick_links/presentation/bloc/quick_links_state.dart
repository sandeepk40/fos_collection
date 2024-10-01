part of "quick_links_bloc.dart";

sealed class QuickLinksState extends Equatable {
  const QuickLinksState();

  @override
  List<Object> get props => [];
}

final class QuickLinksInitial extends QuickLinksState {}
