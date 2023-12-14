import "package:realm/realm.dart";

part "record_ptp_db.g.dart";

@RealmModel()
class $RecordPtpDB {
  @PrimaryKey()
  late String id;

  late String hpaNumber;
  late String contactMode;
  late String disposition;
  late String actionCode;
  late String customerEmail;
  late String clusterId;
  late String customerName;

  late double? ptpAmount;
  late String? ptpDate;
  late String? time;

  late String? address;
  late String? comments;

  late String? followUpDate;
  late String? contactNumber;

  late bool? isVehicleSeen;
  late String? vehicleIsWith;

  late List<_RecordPtpFileDB> vehicleImages;
  late String? personContacted;

  late String? subDisposition;

  late bool? isInsuranceClaimSeen;
  late List<_RecordPtpFileDB> insuranceClaimFormImages;
  late bool? isFIRSeen;
  late List<_RecordPtpFileDB> firImages;
  late List<_RecordPtpFileDB> deathCertificateImages;

  late String? visitTypeProof;
  late List<_RecordPtpFileDB> visitProofImages;
  late String? mentionText;

  late String? latitude;
  late String? longitude;
}

@RealmModel()
class _RecordPtpFileDB {
  @PrimaryKey()
  late String filePath;

  late String fileName;
  late String? fileUrl;
}