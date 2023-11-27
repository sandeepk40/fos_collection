import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";

part "record_ptp_req_model.g.dart";

@JsonSerializable()
class RecordPtpRequestModel {
  String hpaNo;
  String contactMode;
  String? personContacted;
  String actionCode;
  String disposition;
  String? subDisposition;
  int? ptpAmount;
  String? ptpDate;
  String? followUpDate;
  String? time;
  String? contactNo;
  String? address;
  String? comments;
  String? mentionText;
  bool isVehicleSeen;
  String? vehicleIsWith;
  List<String> vehicleImage;
  String? numberContacted;
  String? addressVisitied;
  String? visitTypeProof;
  String? longitude;
  String? latitude;
  List<String> imageProof;
  List<String> insuranceClaimFormImage;
  List<String> deathCertificateImage;
  List<String> fir;
  bool isFIRSeen;
  bool isInsuranceClaimSeen;
  String? customerName;
  String? customerEmail;
  String? clusterId;

  RecordPtpRequestModel(
      {required this.hpaNo,
      required this.contactMode,
      required this.actionCode,
      required this.disposition,
      this.personContacted,
      this.subDisposition,
      this.ptpAmount,
      this.ptpDate,
      this.followUpDate,
      this.time,
      this.contactNo,
      this.address,
      this.comments,
      this.mentionText,
      this.isVehicleSeen = false,
      this.vehicleIsWith,
      this.vehicleImage = const [],
      this.numberContacted,
      this.addressVisitied,
      this.visitTypeProof,
      this.imageProof = const [],
      this.insuranceClaimFormImage = const [],
      this.deathCertificateImage = const [],
      this.fir = const [],
      this.isFIRSeen = false,
      this.isInsuranceClaimSeen = false,
      this.clusterId,
      this.customerEmail,
      this.longitude,
      this.latitude,
      this.customerName});

  factory RecordPtpRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpRequestModelToJson(this);
}
