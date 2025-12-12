part of 'non_customer_visit_bloc.dart';

sealed class NonCustomerVisitEvent extends Equatable {
  const NonCustomerVisitEvent();
}

final class InitialNonCustomerVisitEvent extends NonCustomerVisitEvent {
  final NonCustomerVisitEntity? entity;
  InitialNonCustomerVisitEvent({this.entity});

  @override
  List<Object?> get props => [entity];
}

final class NonCustomerVisitFieldChangedEvent extends NonCustomerVisitEvent {
  final String? visitType;
  final String? visitLocationName;
  final String? address;
  final String? loanAccountNumber;
  final double? latitude;
  final double? longitude;
  final DateTime? visitDate;

  NonCustomerVisitFieldChangedEvent({
    this.visitType,
    this.visitLocationName,
    this.address,
    this.loanAccountNumber,
    this.latitude,
    this.longitude,
    this.visitDate,
  });

  @override
  List<Object?> get props => [
        visitType,
        visitLocationName,
        address,
        loanAccountNumber,
        latitude,
        longitude,
        visitDate,
      ];
}

class ResetNonCustomerVisitFieldsEvent extends NonCustomerVisitEvent {
  @override
  List<Object?> get props => [];
}

final class SubmitNonCustomerVisitEvent extends NonCustomerVisitEvent {
  SubmitNonCustomerVisitEvent();
  @override
  List<Object?> get props => [];
}
