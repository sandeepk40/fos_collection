import "package:image_picker/image_picker.dart";
import "package:realm/realm.dart";
import "package:database/collection/data_sync/tables/record_ptp_db.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../disposition/record_ptp/domain/entities/media_upload_entity.dart";
import "../../../../disposition/record_ptp/domain/entities/quick_pay_entity.dart";
import "../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";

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
  static const String isValidContactNumber = "isInvalidContactNo";
  static const String personContacted = "personContacted";
  static const String isVehicleSeen = "isVehicleSeen";
  static const String vehicleIsWith = "vehicleIsWith";
  static const String vehicleImageData = "vehicleImageData";
  static const String subDisposition = "subDisposition";
  static const String isInsuranceClaimSeen = "isInsuranceClaimSeen";
  static const String insuranceClaimFormImageData =
      "insuranceClaimFormImageData";
  static const String isFIRSeen = "isFIRSeen";
  static const String firData = "firData";
  static const String surrenderLetterData = "surrenderLetterData";
  static const String deathCertificateImageData = "deathCertificateImageData";
  static const String vehicleInsuranceImageData = "vehicleInsuranceImageData";
  static const String visitTypeProof = "visitTypeProof";
  static const String imageProofData = "imageProofData";
  static const String mentionText = "mentionText";
  static const String longitude = "longitude";
  static const String latitude = "latitude";
  static const String allocatedUser = "allocatedUser"; // String?
  static const String autoFollowupDays = "autoFollowUpDays"; // int
  static const String autoFollowupUnpaid = "autoFollowUpUnpaid"; // bool
  static const String autoFollowupMonthEnd = "autoFollowUpMonthEnd"; // bool
  static const String enableSupervisorVisitFlag =
      "enableSupervisorVisitFlag"; // bool
  static const String enableSRVisit = "enableSRVisit"; // bool?
  static const String transactionTypeDesc = "transactionTypeDesc"; // String
  static const String transactionAmount = "transactionAmount"; // double
  static const String transactionDetails =
      "transactionDetails"; // List<Map<String, dynamic>>
  static const String dispositionSubmitDate = "dispositionSubmitDate";
  static const String consentLetterImageData = "consentLetterImageData";
  static const String medicalReportImageData = "medicalReportImageData";
  static const String notaryAgreementImageData = "notaryAgreementImageData";
  static const String vehicleSeizeImageData = "vehicleSeizeImageData";
  static const String isSupervisor = "abm";
  static const String allowLinkedLoanDisposition = "allowLinkedLoanDisposition";
  static const String isContactUnverified = "isContactUnverified";
  static const String primaryContactNo = "primaryContactNo";
  static const String isSme = "isSme";
  static const String quickPayData = "quickPayData";

  Future<Map<String, dynamic>> toJson({required RecordPtpDB dbModel}) async {
    Map<String, dynamic> data = {
      hpaNo: dbModel.hpaNumber ?? "",
      contactMode: dbModel.contactMode ?? "",
      disposition: dbModel.disposition ?? "",
      actionCode: dbModel.actionCode ?? "",
      customerEmail: dbModel.customerEmail ?? "",
      clusterId: dbModel.clusterId ?? "",
      customerName: dbModel.customerName ?? "",
      allowLinkedLoanDisposition: dbModel.allowLinkedLoanDisposition,
      isSupervisor: dbModel.isSupervisor,
      isContactUnverified: dbModel.isContactUnverified,
      primaryContactNo: dbModel.primaryContactNo,
      dispositionSubmitDate: dbModel.dispositionSubmitDate,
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
    data[vehicleImageData] = vehicleImageList;

    if (dbModel.subDisposition != null) {
      data[subDisposition] = dbModel.subDisposition;
    }
    if (dbModel.isInsuranceClaimSeen != null) {
      data[isInsuranceClaimSeen] = dbModel.isInsuranceClaimSeen;
    }
    var insuranceClaimFormImageList =
        _createUploadFileRecords(fileRecords: dbModel.insuranceClaimFormImages);
    data[insuranceClaimFormImageData] = insuranceClaimFormImageList;

    if (dbModel.isFIRSeen != null) {
      data[isFIRSeen] = dbModel.isFIRSeen;
    }
    var firImageList = _createUploadFileRecords(fileRecords: dbModel.firImages);
    data[firData] = firImageList;

    var surrenderLetterImageList =
        _createUploadFileRecords(fileRecords: dbModel.surrenderLetterImages);
    data[surrenderLetterData] = surrenderLetterImageList;

    var deathCertificateImageList =
        _createUploadFileRecords(fileRecords: dbModel.deathCertificateImages);
    data[deathCertificateImageData] = deathCertificateImageList;

    if (dbModel.visitTypeProof != null) {
      data[visitTypeProof] = dbModel.visitTypeProof;
    }

    var visitProofImageList =
        _createUploadFileRecords(fileRecords: dbModel.visitProofImages);
    data[imageProofData] = visitProofImageList;

    if (dbModel.mentionText != null) {
      data[mentionText] = dbModel.mentionText;
    }
    if (dbModel.latitude != null) {
      data[latitude] = dbModel.latitude;
    }
    if (dbModel.longitude != null) {
      data[longitude] = dbModel.longitude;
    }
    if (dbModel.allocatedUser != null) {
      data[allocatedUser] = dbModel.allocatedUser;
    }
    if (dbModel.autoFollowupDays != null) {
      data[autoFollowupDays] = dbModel.autoFollowupDays;
    }
    if (dbModel.autoFollowupUnpaid != null) {
      data[autoFollowupUnpaid] = dbModel.autoFollowupUnpaid;
    }
    if (dbModel.autoFollowupMonthEnd != null) {
      data[autoFollowupMonthEnd] = dbModel.autoFollowupMonthEnd;
    }
    if (dbModel.enableSupervisorVisitFlag != null) {
      data[enableSupervisorVisitFlag] = dbModel.enableSupervisorVisitFlag;
    }
    if (dbModel.enableSRVisit != null) {
      data[enableSRVisit] = dbModel.enableSRVisit;
    }
    data[transactionDetails] = _createTransactionDetails(
        transactionDetails: dbModel.transactionDetails);

    if (dbModel.quickPayData != null) {
      data[quickPayData] =
          _createQuickPayData(quickPayData: dbModel.quickPayData);
    }

    var vehicleInsuranceImageList =
        _createUploadFileRecords(fileRecords: dbModel.vehicleInsuranceImages);
    data[vehicleInsuranceImageData] = vehicleInsuranceImageList;

    var consentLetterImageList =
        _createUploadFileRecords(fileRecords: dbModel.consentLetterImages);
    data[consentLetterImageData] = consentLetterImageList;

    var medicalReportImageList =
        _createUploadFileRecords(fileRecords: dbModel.medicalReportImages);
    data[medicalReportImageData] = medicalReportImageList;
    var notaryAgreementImageList =
        _createUploadFileRecords(fileRecords: dbModel.notaryAgreementImages);
    data[notaryAgreementImageData] = notaryAgreementImageList;
    var vehicleSeizeImageList =
        _createUploadFileRecords(fileRecords: dbModel.vehicleSeizeImages);
    data[vehicleSeizeImageData] = vehicleSeizeImageList;

    return data;
  }

  List<Map<String, dynamic>> _createTransactionDetails(
      {required List<RecordPtpTransactionDetailDB> transactionDetails}) {
    return transactionDetails
        .map((e) => {
              transactionTypeDesc: e.transactionTypeDesc,
              transactionAmount: e.transactionAmount,
            })
        .toList();
  }

  Map<String, dynamic>? _createQuickPayData({
    required QuickPayDataDB? quickPayData,
  }) {
    if (quickPayData == null) return null;
    return {
      "hpaNo": quickPayData.hpaNo,
      "phoneNumber": quickPayData.phoneNumber,
      "penalCharges": quickPayData.penalCharges,
      "crcAmount": quickPayData.crcAmount,
      "emiAmount": quickPayData.emiAmount,
    };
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
    if ((json[vehicleImageData] as List<dynamic>?) != null) {
      vehicleImageList = await _createFiles(
          files: recordPtpEntity.selectedVehicleImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> insuranceClaimFormImageList = [];
    if ((json[insuranceClaimFormImageData] as List<dynamic>?) != null) {
      insuranceClaimFormImageList = await _createFiles(
          files: recordPtpEntity.selectedInsuranceClaimFormImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> firImageList = [];
    if ((json[firData] as List<dynamic>?) != null) {
      firImageList = await _createFiles(
          files: recordPtpEntity.selectedFIRImages, fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> surrenderLetterImageList = [];
    if ((json[surrenderLetterData] as List<dynamic>?) != null) {
      surrenderLetterImageList = await _createFiles(
          files: recordPtpEntity.selectedSurrenderLetterImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> deathCertificateImageList = [];
    if ((json[deathCertificateImageData] as List<dynamic>?) != null) {
      deathCertificateImageList = await _createFiles(
          files: recordPtpEntity.selectedDeathCertificateImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> imageProofList = [];
    if ((json[imageProofData] as List<dynamic>?) != null) {
      imageProofList = await _createFiles(
          files: recordPtpEntity.selectedProofOfImages,
          fileHandler: fileHandler);
    }

    var transactionDetailsMap =
        json[transactionDetails] as List<Map<String, dynamic>>?;
    List<RecordPtpTransactionDetailDB> transactionDetailList = [];
    if (transactionDetailsMap != null) {
      transactionDetailList = _createTransactionDetailsDB(
          transactionDetails: transactionDetailsMap);
    }

    List<RecordPtpFileDB> vehicleInsuranceImageList = [];
    if ((json[vehicleInsuranceImageData] as List<dynamic>?) != null) {
      vehicleInsuranceImageList = await _createFiles(
          files: recordPtpEntity.selectedVehicleInsuranceImages,
          fileHandler: fileHandler);
    }

    List<RecordPtpFileDB> consentLetterImageList = [];
    if ((json[consentLetterImageData] as List<dynamic>?) != null) {
      imageProofList = await _createFiles(
          files: recordPtpEntity.selectedConsentLetterImages,
          fileHandler: fileHandler);
    }

    List<RecordPtpFileDB> medicalReportImageList = [];
    if ((json[medicalReportImageData] as List<dynamic>?) != null) {
      medicalReportImageList = await _createFiles(
          files: recordPtpEntity.selectedMedicalReportsImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> notaryAgreementImageList = [];
    if ((json[notaryAgreementImageData] as List<dynamic>?) != null) {
      notaryAgreementImageList = await _createFiles(
          files: recordPtpEntity.selectedNotaryAgreementImages,
          fileHandler: fileHandler);
    }
    List<RecordPtpFileDB> vehicleSeizeImageList = [];
    if ((json[vehicleSeizeImageData] as List<dynamic>?) != null) {
      vehicleSeizeImageList = await _createFiles(
          files: recordPtpEntity.selectedGovtLetterImages,
          fileHandler: fileHandler);
    }

    QuickPayDataDB? quickPayDataObj;
    var quickPayMap = json[quickPayData] as Map<String, dynamic>?;

    if (quickPayMap != null) {
      quickPayDataObj = QuickPayDataDB(
        quickPayMap["hpaNo"] as String,
        quickPayMap["phoneNumber"] as String,
        (quickPayMap["penalCharges"] as num?)?.toDouble() ?? 0.0,
        (quickPayMap["crcAmount"] as num?)?.toDouble() ?? 0.0,
        (quickPayMap["emiAmount"] as num?)?.toDouble() ?? 0.0,
      );
    }

    return RecordPtpDB(
      ObjectId().toString(),
      primaryContactNo: json[primaryContactNo],
      isContactUnverified: json[isContactUnverified],
      hpaNumber: json[hpaNo] as String? ?? "",
      contactMode: json[contactMode] as String? ?? "",
      disposition: json[disposition] as String? ?? "",
      actionCode: json[actionCode] as String? ?? "",
      customerEmail: json[customerEmail] as String? ?? "",
      clusterId: json[clusterId] as String? ?? "",
      customerName: json[customerName] as String? ?? "",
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
      surrenderLetterImages: surrenderLetterImageList,
      deathCertificateImages: deathCertificateImageList,
      visitTypeProof: json[visitTypeProof] as String?,
      visitProofImages: imageProofList,
      mentionText: json[mentionText] as String?,
      latitude: json[latitude] as String?,
      longitude: json[longitude] as String?,
      allocatedUser: json[allocatedUser] as String?,
      autoFollowupDays: json[autoFollowupDays] as int?,
      autoFollowupUnpaid: json[autoFollowupUnpaid] as bool?,
      autoFollowupMonthEnd: json[autoFollowupMonthEnd] as bool?,
      enableSupervisorVisitFlag: json[enableSupervisorVisitFlag] as bool?,
      enableSRVisit: json[enableSRVisit] as bool?,
      transactionDetails: transactionDetailList,
      vehicleInsuranceImages: vehicleInsuranceImageList,
      consentLetterImages: consentLetterImageList,
      medicalReportImages: medicalReportImageList,
      notaryAgreementImages: notaryAgreementImageList,
      vehicleSeizeImages: vehicleSeizeImageList,
      isSupervisor: json[isSupervisor],
      allowLinkedLoanDisposition: json[allowLinkedLoanDisposition],
      dispositionSubmitDate: json[dispositionSubmitDate],
      quickPayData: quickPayDataObj,
    );
  }

  static Future<List<RecordPtpFileDB>> _createFiles(
      {required List<XFile> files, required FileHandler fileHandler}) async {
    List<RecordPtpFileDB> records = [];
    for (var file in files) {
      String filePath =
          await fileHandler.copyToDocumentsFolderWithUniqueFileName(
              sourceFilePath: file.path,
              folderPath: FileConstants.recordPtpImagePath);
      records.add(RecordPtpFileDB(filePath));
    }
    return records;
  }

  List<RecordPtpTransactionDetailDB> _createTransactionDetailsDB(
      {required List<Map<String, dynamic>> transactionDetails}) {
    return transactionDetails
        .map((e) => RecordPtpTransactionDetailDB(
              ObjectId(),
              transactionTypeDesc: e[transactionTypeDesc] as String?,
              transactionAmount: e[transactionAmount] as double?,
            ))
        .toList();
  }
}
