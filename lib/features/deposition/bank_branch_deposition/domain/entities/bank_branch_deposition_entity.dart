import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../data/model/bank_branch_deposition_request_model.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "bank_branch_ack_pis_entity.dart";
import "mapped_bank_detail_entity.dart";
import "mmfsl_branch_detail_entity.dart";

class BankBranchDepositionEntity with EquatableMixin {
  BankBranchDepositionEntity({
    required this.payInSlipNo,
    required this.payInSlipAmount,
    required this.totalNoOfReceipts,
    required this.paymentMode,
    this.bankBranch,
    this.bankBranchCode,
    this.placeOfDepositType,
    this.listMMFSLBranchDetailEntity,
    this.listBankBranchAndCode,
    this.receiptDetails,
    this.listBankDetails,
    this.listBankBranchAckPisEntity = const [],
    this.latitude,
    this.longitude,
    this.reason,
    this.reasonType,
    this.isRectify,
    this.cancelPisNumbers,
    this.executiveBranchCode,
    this.isCashCollectedOffline,
  });

  final String payInSlipNo;
  final double payInSlipAmount;
  final int totalNoOfReceipts;
  String paymentMode;
  String? bankBranch;
  String? bankBranchCode;
  PlaceOfDepositType? placeOfDepositType;
  List<MMFSLBranchDetailEntity>? listMMFSLBranchDetailEntity;
  List<String>? listBankBranchAndCode;
  List<ReceiptDataEntity>? receiptDetails;
  List<MappedBankDetailEntity>? listBankDetails;
  List<BankBranchAckPisEntity> listBankBranchAckPisEntity;
  String? latitude;
  String? longitude;
  String? reason;
  String? reasonType;
  bool? isRectify;
  List<String>? cancelPisNumbers;
  String? executiveBranchCode;
  bool? isCashCollectedOffline;

  BankBranchDepositionEntity copyWith({
    String? payInSlipNo,
    double? payInSlipAmount,
    int? totalNoOfReceipts,
    String? paymentMode,
    String? bankBranch,
    String? bankBranchCode,
    PlaceOfDepositType? placeOfDepositType,
    List<MMFSLBranchDetailEntity>? listMMFSLBranchDetailEntity,
    List<String>? listBankBranchAndCode,
    XFile? selectedAcknowledgmentSlipImage,
    List<ReceiptDataEntity>? receiptDetails,
    List<MappedBankDetailEntity>? listBankDetails,
    List<BankBranchAckPisEntity>? listBankBranchAckPisEntity,
    String? latitude,
    String? longitude,
    String? reason,
    String? reasonType,
    bool? isRectify,
    List<String>? cancelPisNumbers,
    String? executiveBranchCode,
    bool? isCashCollectedOffline,
  }) {
    return BankBranchDepositionEntity(
      payInSlipNo: payInSlipNo ?? this.payInSlipNo,
      payInSlipAmount: payInSlipAmount ?? this.payInSlipAmount,
      totalNoOfReceipts: totalNoOfReceipts ?? this.totalNoOfReceipts,
      paymentMode: paymentMode ?? this.paymentMode,
      bankBranch: bankBranch ?? this.bankBranch,
      bankBranchCode: bankBranchCode ?? this.bankBranchCode,
      listMMFSLBranchDetailEntity:
          listMMFSLBranchDetailEntity ?? this.listMMFSLBranchDetailEntity,
      listBankBranchAndCode:
          listBankBranchAndCode ?? this.listBankBranchAndCode,
      placeOfDepositType: placeOfDepositType ?? this.placeOfDepositType,
      receiptDetails: receiptDetails ?? this.receiptDetails,
      listBankDetails: listBankDetails ?? this.listBankDetails,
      listBankBranchAckPisEntity:
          listBankBranchAckPisEntity ?? this.listBankBranchAckPisEntity,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      reason: reason ?? this.reason,
      reasonType: reasonType ?? this.reasonType,
      isRectify: isRectify ?? this.isRectify,
      cancelPisNumbers: cancelPisNumbers ?? this.cancelPisNumbers,
      executiveBranchCode: executiveBranchCode ?? this.executiveBranchCode,
      isCashCollectedOffline:
          isCashCollectedOffline ?? this.isCashCollectedOffline,
    );
  }

  BankBranchDepositionRequestModel getRequestModel() {
    final BankBranchDepositionRequestModel requestModel =
        BankBranchDepositionRequestModel();
    requestModel.pisNumber = payInSlipNo;
    requestModel.pisAmount = payInSlipAmount;
    requestModel.totalNoOfReceipts = totalNoOfReceipts;
    requestModel.paymentMode = paymentMode.toUpperCase();
    if (placeOfDepositType == PlaceOfDepositType.mmfslBranch) {
      requestModel.branchCode = executiveBranchCode;
    }
    requestModel.execBranchCode = executiveBranchCode;
    requestModel.placeOfDeposit =
        placeOfDepositType == PlaceOfDepositType.bank ? kBank : kMMFSL;
    requestModel.custName = loggedInUserName;
    requestModel.latitude = latitude;
    requestModel.longitude = longitude;
    requestModel.isRectify = isRectify;

    List<ReceiptDetailsRequestModel> listReceiptDetailsRequestModel = [];
    receiptDetails?.forEach((element) {
      ReceiptDetailsRequestModel receiptDetailsRequestModel =
          ReceiptDetailsRequestModel();
      receiptDetailsRequestModel.receiptNo = element.receiptNo;
      receiptDetailsRequestModel.hpaNo = element.hpaNo;
      receiptDetailsRequestModel.receiptAmount = element.receiptAmount;
      receiptDetailsRequestModel.receiptDate = element.receiptDate;
      receiptDetailsRequestModel.customerName = element.customerName;
      receiptDetailsRequestModel.branch = element.branch;
      receiptDetailsRequestModel.accountType = element.accountType;
      receiptDetailsRequestModel.status = element.status;

      listReceiptDetailsRequestModel.add(receiptDetailsRequestModel);
    });

    List<BankDetailsWithAckSlipModel> listBankDetailsWithAckSlipModel = [];
    if (placeOfDepositType == PlaceOfDepositType.bank) {
      requestModel.reason = reason;
      requestModel.reasonType = reasonType;
      requestModel.cancelPisNumbers = cancelPisNumbers;

      for (var element in listBankBranchAckPisEntity) {
        listBankDetailsWithAckSlipModel.add(
          BankDetailsWithAckSlipModel(
              bankCode: int.parse(
                  element.selectedMappedBankDetailEntity?.branchKey ?? "0"),
              branchName: element.selectedMappedBankDetailEntity?.branchName,
              tcCode: element.selectedMappedBankDetailEntity?.tcCode,
              acknowledgementSlip: element.acknowledgementSlip != null
                  ? element.acknowledgementSlip
                  : CommonUtils.getImageToBase64(element.selectedAckSlipImage),
              acknowledgementSlipName: element.acknowledgementSlipName),
        );
      }
      requestModel.bankDetailsWithAckSlip = listBankDetailsWithAckSlipModel;
    }
    requestModel.receiptDetails = listReceiptDetailsRequestModel;
    return requestModel;
  }

  List<String> getPlaceOfDepositList() {
    if (paymentMode == kCheque.toUpperCase() ||
        paymentMode == kDD ||
        (isCashCollectedOffline ?? false)) {
      return [kMMFSLBranch];
    } else {
      return [kMMFSLBranch];
      // Removed the Bank as per Disha's communication. 
      // Bank will get enabled in future.
      // return [kBank, kMMFSLBranch];
    }
  }

  String getSelectedPlaceOfDeposit() {
    if (placeOfDepositType == PlaceOfDepositType.bank) {
      return kBank;
    } else if (placeOfDepositType == PlaceOfDepositType.mmfslBranch) {
      return kMMFSLBranch;
    } else {
      return "";
    }
  }

  bool isEnablePlaceOfDeposit() {
    return (paymentMode == kCheque.toUpperCase() ||
            paymentMode == kDD ||
            (isCashCollectedOffline ?? false))
        ? false
        : true;
  }

  @override
  List<Object?> get props => [
        payInSlipNo,
        payInSlipAmount,
        totalNoOfReceipts,
        paymentMode,
        placeOfDepositType,
        listBankBranchAndCode,
        receiptDetails,
        listBankDetails,
        listBankBranchAckPisEntity,
        executiveBranchCode
      ];
}

enum PlaceOfDepositType {
  bank,
  mmfslBranch,
}
