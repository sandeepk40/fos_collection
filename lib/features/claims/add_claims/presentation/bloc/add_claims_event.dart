part of "add_claims_bloc.dart";

sealed class AddClaimsEvent {}

final class InitAddClaimsPageEvent extends AddClaimsEvent {}

final class SubmitClaimsEvent extends AddClaimsEvent {}

final class updateModeOfTravelEvent extends AddClaimsEvent {
  final String modeOfTravel;

  updateModeOfTravelEvent({required this.modeOfTravel});

  List<Object?> get props => [modeOfTravel];
}

final class updateVisitPurposeEvent extends AddClaimsEvent {
  final String visitPurpose;

  updateVisitPurposeEvent({required this.visitPurpose});

  List<Object?> get props => [visitPurpose];
}

final class updatePurposeEvent extends AddClaimsEvent {
  final String purpose;
  final int index;
  updatePurposeEvent({required this.purpose, required this.index});

  List<Object?> get props => [purpose, index];
}

final class updateApplicationIdEvent extends AddClaimsEvent {
  final String? applicationID;

  updateApplicationIdEvent({this.applicationID});

  List<Object?> get props => [applicationID];
}

final class updateCustomerNameEvent extends AddClaimsEvent {
  final String customerName;

  updateCustomerNameEvent({required this.customerName});

  List<Object?> get props => [customerName];
}

final class updateSubPurposeEvent extends AddClaimsEvent {
  final String subPurpose;
  final int index;

  updateSubPurposeEvent({required this.subPurpose, required this.index});

  List<Object?> get props => [subPurpose, index];
}
