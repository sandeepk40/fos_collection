import "package:image_picker/image_picker.dart";
import "package:realm/realm.dart";
import "package:database/collection/data_sync/tables/record_ptp_db.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../disposition/record_ptp/domain/entities/media_upload_entity.dart";
import "../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../../payment/data/model/collect_payment_req_model.dart";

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
  static const String vehicleImage = "vehicleImageData";
  static const String subDisposition = "subDisposition";
  static const String isInsuranceClaimSeen = "isInsuranceClaimSeen";
  static const String insuranceClaimFormImage = "insuranceClaimFormImageData";
  static const String isFIRSeen = "isFIRSeen";
  static const String fir = "firData";
  static const String deathCertificateImage = "deathCertificateImageData";
  static const String visitTypeProof = "visitTypeProof";
  static const String imageProof = "imageProofData";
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
        _createUploadFileRecords(fileRecords: dbModel.vehicleImages);
    data[vehicleImage] = vehicleImageList;

    if (dbModel.subDisposition != null) {
      data[subDisposition] = dbModel.subDisposition;
    }
    if (dbModel.isInsuranceClaimSeen != null) {
      data[isInsuranceClaimSeen] = dbModel.isInsuranceClaimSeen;
    }
    var insuranceClaimFormImageList =
        _createUploadFileRecords(fileRecords: dbModel.insuranceClaimFormImages);
    data[insuranceClaimFormImage] = insuranceClaimFormImageList;

    if (dbModel.isFIRSeen != null) {
      data[isFIRSeen] = dbModel.isFIRSeen;
    }
    var firImageList = _createUploadFileRecords(fileRecords: dbModel.firImages);
    data[fir] = firImageList;

    var deathCertificateImageList =
        _createUploadFileRecords(fileRecords: dbModel.deathCertificateImages);
    data[deathCertificateImage] = deathCertificateImageList;

    if (dbModel.visitTypeProof != null) {
      data[visitTypeProof] = dbModel.visitTypeProof;
    }

    var visitProofImageList =
        _createUploadFileRecords(fileRecords: dbModel.visitProofImages);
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

  List<Map<String, dynamic>> _createUploadFileRecords(
      {required List<RecordPtpFileDB> fileRecords}) {
    List<Map<String, dynamic>> requestMaps = [];
    for (var fileRecord in fileRecords) {
      MediaUploadEntity mediaUploadEntity = MediaUploadEntity(
          imageName: fileRecord.fileName,
          imageS3key: fileRecord.s3Key,
          imageExtension: CommonUtils.getFileExtension(fileRecord.filePath));
      requestMaps.add(mediaUploadEntity.toMap());
    }

    return requestMaps;
  }

  Future<RecordPtpDB> createRecordPtp(
      {required RecordPtpEntity recordPtpEntity}) async {
    Map<String, dynamic> json = recordPtpEntity.toJson();
    List<RecordPtpFileDB> vehicleImageList = [];
    if ((json[vehicleImage] as List<dynamic>?) != null) {
      vehicleImageList = await _createFiles(
          files: recordPtpEntity.selectedVehicleImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> insuranceClaimFormImageList = [];
    if ((json[insuranceClaimFormImage] as List<dynamic>?) != null) {
      insuranceClaimFormImageList = await _createFiles(
          files: recordPtpEntity.selectedInsuranceClaimFormImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> firImageList = [];
    if ((json[fir] as List<dynamic>?) != null) {
      firImageList = await _createFiles(
          files: recordPtpEntity.selectedFIRImages, fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> deathCertificateImageList = [];
    if ((json[deathCertificateImage] as List<dynamic>?) != null) {
      deathCertificateImageList = await _createFiles(
          files: recordPtpEntity.selectedDeathCertificateImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> imageProofList = [];
    if ((json[imageProof] as List<dynamic>?) != null) {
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
      records.add(RecordPtpFileDB(filePath));
    }
    return records;
  }
}
