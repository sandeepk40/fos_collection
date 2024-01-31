import "package:equatable/equatable.dart";

class DispositionHistoryEntity extends Equatable {
  String referenceNumber;
  String creationDate;
  String modeOfContact;
  String disposition;
  String subDisposition;
  String actionCode;

  DispositionHistoryEntity({
    required this.referenceNumber,
    required this.creationDate,
    required this.modeOfContact,
    required this.disposition,
    required this.subDisposition,
    required this.actionCode,
  });

  @override
  List<Object?> get props => [
        referenceNumber,
        creationDate,
        modeOfContact,
        disposition,
        subDisposition,
        actionCode
      ];
}
