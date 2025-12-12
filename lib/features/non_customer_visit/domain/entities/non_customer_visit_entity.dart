import "dart:ffi";

import "package:equatable/equatable.dart";

class NonCustomerVisitEntity with EquatableMixin {
  NonCustomerVisitEntity({
    required this.visitType,
    required this.visitLocationName,
    required this.address,
    required this.loanAccountNumber,
    required this.latitude,
    required this.longitude,
    required this.visitDate,
  });

  String visitType;
  String visitLocationName;
  String address;
  String loanAccountNumber;
  double latitude;
  double longitude;
  DateTime visitDate;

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
