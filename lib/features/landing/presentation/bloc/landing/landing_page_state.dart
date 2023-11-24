part of 'landing_page_bloc.dart';



abstract class LandingPageState extends Equatable {
  final int tabIndex;

  const LandingPageState({required this.tabIndex});
}

class LandingPageInitial extends LandingPageState {
  const LandingPageInitial({required super.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}


