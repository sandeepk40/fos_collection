part of "add_claims_bloc.dart";

@immutable
abstract class AddClaimsEvent {}

class InitAddClaimsPageEvent extends AddClaimsEvent {}

class SubmitClaimsEvent extends AddClaimsEvent {}

class updateModeOfTravelEvent extends AddClaimsEvent {
  final String modeOfTravel;

  updateModeOfTravelEvent({required this.modeOfTravel});

  List<Object?> get props => [modeOfTravel];
}

class updateVisitPurposeEvent extends AddClaimsEvent {
  final String visitPurpose;

  updateVisitPurposeEvent({required this.visitPurpose});

  List<Object?> get props => [visitPurpose];
}

class updatePurposeEvent extends AddClaimsEvent {
  final String purpose;

  updatePurposeEvent({required this.purpose});

  List<Object?> get props => [purpose];
}
