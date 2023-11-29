part of 'landing_page_bloc.dart';

abstract class LandingPageEvent extends Equatable {
  const LandingPageEvent();
}

class TabChange extends LandingPageEvent {
  final int tabIndex;

  TabChange({required this.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}

