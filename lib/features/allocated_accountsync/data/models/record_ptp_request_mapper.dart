import "package:image_picker/image_picker.dart";
import "package:realm/realm.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/utils/file_handler.dart";
import "../../../record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../record_ptp/domain/entities/record_ptp_enums.dart";
import "record_ptp_db.dart";

class RecordPtpRequestMapper {
  late FileHandler fileHandler;

  RecordPtpRequestMapper({required this.fileHandler});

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
  static const String longitude = "longitude";
  static const String latitude = "latitude";

  Future<Map<String, dynamic>> toJson({required RecordPtpDB dbModel}) async {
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
    var vehicleImageList =
        await _createBase64String(fileRecords: dbModel.vehicleImages);
    data[vehicleImage] = vehicleImageList;

    if (dbModel.subDisposition != null) {
      data[subDisposition] = dbModel.subDisposition;
    }
    if (dbModel.isInsuranceClaimSeen != null) {
      data[isInsuranceClaimSeen] = dbModel.isInsuranceClaimSeen;
    }
    var insuranceClaimFormImageList =
        await _createBase64String(fileRecords: dbModel.insuranceClaimFormImages);
    data[insuranceClaimFormImage] = insuranceClaimFormImageList;

    if (dbModel.isFIRSeen != null) {
      data[isFIRSeen] = dbModel.isFIRSeen;
    }
    var firImageList = await _createBase64String(fileRecords: dbModel.firImages);
    data[fir] = firImageList;

    var deathCertificateImageList =
        await _createBase64String(fileRecords: dbModel.deathCertificateImages);
    data[deathCertificateImage] = deathCertificateImageList;

    if (dbModel.visitTypeProof != null) {
      data[visitTypeProof] = dbModel.visitTypeProof;
    }

    var visitProofImageList =
        await _createBase64String(fileRecords: dbModel.visitProofImages);
    data[imageProof] = visitProofImageList;

    if (dbModel.mentionText != null) {
      data[mentionText] = dbModel.mentionText;
    }
    if (dbModel.latitude != null) {
      data[latitude] = dbModel.latitude;
    }
    if (dbModel.longitude != null) {
      data[longitude] = dbModel.longitude;
    }
    return data;
  }

  Future<List<String>> _createBase64String(
      {required List<RecordPtpFileDB> fileRecords}) async {
    var list = await Future.wait(fileRecords
        .map((e) async => fileHandler.base64StringFromDocumentDir(lastFilePath: e.filePath)));
    return list.whereType<String>().toList();
  }

  Future<RecordPtpDB> createRecordPtp(
      {required RecordPtpEntity recordPtpEntity}) async {
    Map<String, dynamic> json = recordPtpEntity.toJson();
    List<RecordPtpFileDB> vehicleImageList = [];
    if ((json[vehicleImage] as List<String>?) != null) {
      vehicleImageList = await _createFiles(
          files: recordPtpEntity.selectedVehicleImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> insuranceClaimFormImageList = [];
    if ((json[insuranceClaimFormImage] as List<String>?) != null) {
      insuranceClaimFormImageList = await _createFiles(
          files: recordPtpEntity.selectedInsuranceClaimFormImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> firImageList = [];
    if ((json[fir] as List<String>?) != null) {
      firImageList = await _createFiles(
          files: recordPtpEntity.selectedFIRImages, fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> deathCertificateImageList = [];
    if ((json[deathCertificateImage] as List<String>?) != null) {
      deathCertificateImageList = await _createFiles(
          files: recordPtpEntity.selectedDeathCertificateImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> imageProofList = [];
    if ((json[imageProof] as List<String>?) != null) {
      imageProofList = await _createFiles(
          files: recordPtpEntity.selectedProofOfImages,
          fileHandler: fileHandler);
    }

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
      vehicleImages: vehicleImageList,
      personContacted: json[personContacted] as String?,
      subDisposition: json[subDisposition] as String?,
      isInsuranceClaimSeen: json[isInsuranceClaimSeen] as bool?,
      insuranceClaimFormImages: insuranceClaimFormImageList,
      isFIRSeen: json[isFIRSeen] as bool?,
      firImages: firImageList,
      deathCertificateImages: deathCertificateImageList,
      visitTypeProof: json[visitTypeProof] as String?,
      visitProofImages: imageProofList,
      mentionText: json[mentionText] as String?,
      latitude: json[latitude] as String?,
      longitude: json[longitude] as String?,
    );
  }

  static Future<List<RecordPtpFileDB>> _createFiles(
      {required List<XFile> files, required FileHandler fileHandler}) async {
    List<RecordPtpFileDB> records = [];
    for (var file in files) {
      String filePath = await fileHandler.copyToDocumentsFolder(
          file.path, FileConstants.recordPtpImagePath);
      records.add(RecordPtpFileDB(filePath, ""));
    }
    return records;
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
