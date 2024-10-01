part of "quick_links_bloc.dart";

sealed class QuickLinksEvent extends Equatable {
  const QuickLinksEvent();

  @override
  List<Object> get props => [];
}

final class NavigateToSSO extends QuickLinksEvent {
  NavigateToSSO();
}

final class NavigateToYMS extends QuickLinksEvent {
  NavigateToYMS();
}
