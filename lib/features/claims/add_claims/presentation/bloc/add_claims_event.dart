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
  final int index;
  updatePurposeEvent({required this.purpose, required this.index});

  List<Object?> get props => [purpose, index];
}

class updateApplicationIdEvent extends AddClaimsEvent {
  final String? applicatioinID;

  updateApplicationIdEvent({this.applicatioinID});

  List<Object?> get props => [applicatioinID];
}

class updateCustomerNameEvent extends AddClaimsEvent {
  final String customerName;

  updateCustomerNameEvent({required this.customerName});

  List<Object?> get props => [customerName];
}

class updateSubPurposeEvent extends AddClaimsEvent {
  final String subPurpose;
  final int index;

  updateSubPurposeEvent({required this.subPurpose, required this.index});

  List<Object?> get props => [subPurpose, index];
}

class updateApplicationIdEvent extends AddClaimsEvent {
  final String? applicatioinID;

  updateApplicationIdEvent({this.applicatioinID});

  List<Object?> get props => [applicatioinID];
}

class updateCustomerNameEvent extends AddClaimsEvent {
  final String customerName;

  updateCustomerNameEvent({required this.customerName});

  List<Object?> get props => [customerName];
}

class updateSubPurposeEvent extends AddClaimsEvent {
  final String subPurpose;

  updateSubPurposeEvent({required this.subPurpose});

  List<Object?> get props => [subPurpose];
}
