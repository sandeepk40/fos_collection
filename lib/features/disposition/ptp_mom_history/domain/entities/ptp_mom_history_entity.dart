import "package:equatable/equatable.dart";

class PtpMomHistoryDataEntity extends Equatable {
  final List<PtpMomHistoryEntity> ptpMomHistory;

  PtpMomHistoryDataEntity({required this.ptpMomHistory});

  @override
  List<Object?> get props => [ptpMomHistory];
}

class PtpMomHistoryEntity extends Equatable {
  String referenceNumber;
  String creationDate;
  String modeOfContact;
  String disposition;
  String subDisposition;
  String actionCode;

  PtpMomHistoryEntity({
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
