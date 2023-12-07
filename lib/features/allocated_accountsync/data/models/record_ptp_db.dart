import "package:realm/realm.dart";

part "record_ptp_db.g.dart";

@RealmModel()
class $RecordPtpDB {
  @PrimaryKey()
  late ObjectId id;

  late String hpaNumber;
  late String contactMode;
  late String disposition;
  late String actionCode;
  late String customerEmail;
  late String clusterId;
  late String customerName;
  late String syncStatus;

  late double? ptpAmount;
  late String? ptpDate;
  late String? time;

  late String? address;
  late String? comments;

  late String? followUpDate;
  late String? contactNumber;

  late bool? isVehicleSeen;
  late String? vehicleIsWith;

  late List<String> vehicleImages;
  late String? personContacted;

  late String? subDisposition;

  late bool? isInsuranceClaimSeen;
  late List<String> insuranceClaimFormImages;
  late bool? isFIRSeen;
  late List<String> firImages;
  late List<String> deathCertificateImages;

  late String? visitTypeProof;
  late List<String> visitProofImages;
  late String? mentionText;
  late String? syncError;
}
