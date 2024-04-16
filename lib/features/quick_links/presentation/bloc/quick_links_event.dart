part of "quick_links_bloc.dart";

abstract class QuickLinksEvent extends Equatable {
  const QuickLinksEvent();

  @override
  List<Object> get props => [];
}

class NavigateToSSO extends QuickLinksEvent {
  NavigateToSSO();
}

class NavigateToYMS extends QuickLinksEvent {
  NavigateToYMS();
}
