import "package:equatable/equatable.dart";

class PtpMomHistoryDataEntity {
  final List<PtpMomHistoryEntity> ptpMomHistory;

  PtpMomHistoryDataEntity({required this.ptpMomHistory});
}

class PtpMomHistoryEntity with EquatableMixin {
  String refrenceNumber;
  String date;
  String modeOfContact;
  String disposition;
  String subDisposition;

  PtpMomHistoryEntity({
    required this.refrenceNumber,
    required this.date,
    required this.modeOfContact,
    required this.disposition,
    required this.subDisposition,
  });

  @override
  List<Object?> get props =>
      [refrenceNumber, date, modeOfContact, disposition, subDisposition];
}
