import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";

class PtpMomHistoryDataEntity {
  final List<PtpMomHistoryEntity> ptpMomHistory;

  PtpMomHistoryDataEntity({required this.ptpMomHistory});
}

class PtpMomHistoryEntity with EquatableMixin {
  String referenceNumber;
  String creationDate;
  String modeOfContact;
  String disposition;
  String subDisposition;
  PtpMomHistoryFilterType filterType;

  PtpMomHistoryEntity({
    required this.referenceNumber,
    required this.creationDate,
    required this.modeOfContact,
    required this.disposition,
    required this.subDisposition,
    required this.filterType,
  });

  @override
  List<Object?> get props =>
      [referenceNumber,filterType, creationDate, modeOfContact, disposition, subDisposition];
}
