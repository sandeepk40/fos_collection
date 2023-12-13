import "package:realm/realm.dart";

import "../../../record_ptp/domain/entities/record_ptp_enums.dart";
import "record_ptp_db.dart";

class RecordPtpRequestMapper {
  static const String hpaNo = "hpaNo";
  static const String contactMode = "contactMode";
  static const String disposition = "disposition";
  static const String actionCode = "actionCode";
  static const String customerEmail = "customerEmail";
  static const String clusterId = "clusterId";
  static const String customerName = "customerName";
  static const String ptpAmount = "ptpAmount";
  static const String ptpDate = "ptpDate";
  static const String time = "time";
  static const String address = "address";
  static const String comments = "comments";
  static const String followUpDate = "followUpDate";
  static const String contactNo = "contactNo";
  static const String personContacted = "personContacted";
  static const String isVehicleSeen = "isVehicleSeen";
  static const String vehicleIsWith = "vehicleIsWith";
  static const String vehicleImage = "vehicleImage";
  static const String subDisposition = "subDisposition";
  static const String isInsuranceClaimSeen = "isInsuranceClaimSeen";
  static const String insuranceClaimFormImage = "insuranceClaimFormImage";
  static const String isFIRSeen = "isFIRSeen";
  static const String fir = "fir";
  static const String deathCertificateImage = "deathCertificateImage";
  static const String visitTypeProof = "visitTypeProof";
  static const String imageProof = "imageProof";
  static const String mentionText = "mentionText";
  static const String lat = "lat"; //TODO: may change value
  static const String long = "long"; //TODO: may change value

  static Map<String, dynamic> toJson({required RecordPtpDB dbModel}) {
    Map<String, dynamic> data = {
      hpaNo: dbModel.hpaNumber ?? "",
      contactMode: dbModel.contactMode ?? "",
      disposition: dbModel.disposition ?? "",
      actionCode: dbModel.actionCode ?? "",
      customerEmail: dbModel.customerEmail ?? "",
      clusterId: dbModel.clusterId ?? "",
      customerName: dbModel.customerName ?? "",
    };
    if (dbModel.ptpAmount != null) {
      data[ptpAmount] = dbModel.ptpAmount;
    }
    if (dbModel.ptpDate != null) {
      data[ptpDate] = dbModel.ptpDate;
    }
    if (dbModel.time != null) {
      data[time] = dbModel.time;
    }
    if (dbModel.address != null) {
      data[address] = dbModel.address;
    }
    if (dbModel.comments != null) {
      data[comments] = dbModel.comments;
    }
    if (dbModel.followUpDate != null) {
      data[followUpDate] = dbModel.followUpDate;
    }
    if (dbModel.contactNumber != null) {
      data[contactNo] = dbModel.contactNumber;
    }
    if (dbModel.personContacted != null) {
      data[personContacted] = dbModel.personContacted;
    }
    if (dbModel.isVehicleSeen != null) {
      data[isVehicleSeen] = dbModel.isVehicleSeen;
    }
    if (dbModel.vehicleIsWith != null) {
      data[vehicleIsWith] = dbModel.vehicleIsWith;
    }
    data[vehicleImage] = dbModel.vehicleImages;

    if (dbModel.subDisposition != null) {
      data[subDisposition] = dbModel.subDisposition;
    }
    if (dbModel.isInsuranceClaimSeen != null) {
      data[isInsuranceClaimSeen] = dbModel.isInsuranceClaimSeen;
    }
    data[insuranceClaimFormImage] = dbModel.insuranceClaimFormImages;

    if (dbModel.isFIRSeen != null) {
      data[isFIRSeen] = dbModel.isFIRSeen;
    }
    data[fir] = dbModel.firImages;

    data[deathCertificateImage] = dbModel.deathCertificateImages;

    if (dbModel.visitTypeProof != null) {
      data[visitTypeProof] = dbModel.visitTypeProof;
    }

    data[imageProof] = dbModel.visitProofImages;

    if (dbModel.mentionText != null) {
      data[mentionText] = dbModel.mentionText;
    }
    if (dbModel.lat != null) {
      data[lat] = dbModel.lat;
    }
    if (dbModel.long != null) {
      data[long] = dbModel.long;
    }
    return data;
  }

  static RecordPtpDB createRecordPtp(Map<String, dynamic> json) {
    var vehicleImageList = json[vehicleImage] as List<String>?;
    var insuranceClaimFormImageList = json[insuranceClaimFormImage] as List<String>?;
    var firList  = json[fir] as List<String>?;
    var deathCertificateImageList = json[deathCertificateImage] as List<String>?;
    var imageProofList = json[imageProof] as List<String>?;

    return RecordPtpDB(
      ObjectId().toString(),
      json[hpaNo] as String? ?? "",
      json[contactMode] as String? ?? "",
      json[disposition] as String? ?? "",
      json[actionCode] as String? ?? "",
      json[customerEmail] as String? ?? "",
      json[clusterId] as String? ?? "",
      json[customerName] as String? ?? "",
      ptpAmount: json[ptpAmount] as double?,
      ptpDate: json[ptpDate] as String?,
      time: json[time] as String?,
      address: json[address] as String?,
      comments: json[comments] as String?,
      followUpDate: json[followUpDate] as String?,
      contactNumber: json[contactNo] as String?,
      isVehicleSeen: json[isVehicleSeen] as bool?,
      vehicleIsWith: json[vehicleIsWith] as String?,
      vehicleImages: [],
      personContacted: json[personContacted] as String?,
      subDisposition: json[subDisposition] as String?,
      isInsuranceClaimSeen: json[isInsuranceClaimSeen] as bool?,
      insuranceClaimFormImages: [],
      isFIRSeen: json[isFIRSeen] as bool?,
      firImages: [],
      deathCertificateImages: [],
      visitTypeProof: json[visitTypeProof] as String?,
      visitProofImages: [],
      mentionText: json[mentionText] as String?,
      lat: json[lat] as double?,
      long: json[long] as double?,
    );
  }

/*
  RecordPtpEntity recordPtpEntityFrom({required RecordPtpDB dbModel}) {
    RecordPtpEntity entity = RecordPtpEntity();

    entity.hpaNumberEntity = RecordPtpHpaSearchEntity(
        hpaNumber: dbModel.hpaNo,
        customerEmail: dbModel.customerEmail,
        clusterId: dbModel.clusterId,
        customerName: dbModel.customerName);

    entity.selectModeOfContact = dbModel.contactMode ?? "";
    entity.selectDispositionEntity = DispositionDataOfflineModelEntity(
        dbModel.disposition, dbModel.actionCode);
    entity.amount = dbModel.ptpAmount;
    entity.date = DateTimeHelper.changeDateFormatRecordPtpDb(dbModel.date);
    entity.time = dbModel.time;
    entity.comments = dbModel.comments;

    entity.selectAddressEntity = (dbModel.address?.isNotEmpty ?? false)
        ? ContactAddressEntity(addressLine1: dbModel.address)
        : null;

    entity.selectContactEntity = (dbModel.contactNo?.isNotEmpty ?? false)
        ? ContactNumberEntity(phoneNumber: dbModel.contactNo)
        : null;

    entity.selectPersonContactedEntity =
        (dbModel.personContacted?.isNotEmpty ?? false)
            ? ConfigurationsDataCommonEntity(dbModel.personContacted)
            : null;

    entity.selectedVehicleSeenOption = dbModel.isVehicleSeen == true
        ? kYes
        : (dbModel.isVehicleSeen == false ? kNo : null);

    entity.selectVehicleWithEntity =
        (dbModel.vehicleIsWith?.isNotEmpty ?? false)
            ? ConfigurationsDataCommonEntity(dbModel.vehicleIsWith)
            : null;
    return entity;
  }
  */
}
