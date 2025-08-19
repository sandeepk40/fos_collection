import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/model/bank_branch_deposition_request_model.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "bank_branch_ack_pis_entity.dart";
import "bank_branch_adjusted_receipt_entity.dart";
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
    this.listAckPisEntity = const [],
    this.selectedBankDetailEntity,
    this.latitude,
    this.longitude,
    this.reason,
    this.reasonType,
    this.isRectify,
    this.cancelPisNumbers,
    this.executiveBranchCode,
    this.isCashCollectedOffline,
    this.toBeAdjustedReceipt,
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
  List<AckPisEntity> listAckPisEntity;
  MappedBankDetailEntity? selectedBankDetailEntity;
  String? latitude;
  String? longitude;
  String? reason;
  String? reasonType;
  bool? isRectify;
  List<String>? cancelPisNumbers;
  String? executiveBranchCode;
  bool? isCashCollectedOffline;
  List<BankBranchAdjustedReceiptEntity>? toBeAdjustedReceipt;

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
    MappedBankDetailEntity? selectedBankDetailEntity,
    List<AckPisEntity>? listAckPisEntity,
    String? latitude,
    String? longitude,
    String? reason,
    String? reasonType,
    bool? isRectify,
    List<String>? cancelPisNumbers,
    String? executiveBranchCode,
    bool? isCashCollectedOffline,
    List<BankBranchAdjustedReceiptEntity>? toBeAdjustedReceipt,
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
      listAckPisEntity: listAckPisEntity ?? this.listAckPisEntity,
      selectedBankDetailEntity:
          selectedBankDetailEntity ?? this.selectedBankDetailEntity,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      reason: reason ?? this.reason,
      reasonType: reasonType ?? this.reasonType,
      isRectify: isRectify ?? this.isRectify,
      cancelPisNumbers: cancelPisNumbers ?? this.cancelPisNumbers,
      executiveBranchCode: executiveBranchCode ?? this.executiveBranchCode,
      isCashCollectedOffline:
          isCashCollectedOffline ?? this.isCashCollectedOffline,
      toBeAdjustedReceipt: toBeAdjustedReceipt ?? this.toBeAdjustedReceipt,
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
    requestModel.custName = UserSessionInfo().loggedInUserName;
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

    List<AckSlipModel> listBankDetailsWithAckSlipModel = [];
    if (placeOfDepositType == PlaceOfDepositType.bank) {
      requestModel.reason = reason;
      requestModel.reasonType = reasonType;
      requestModel.cancelPisNumbers = cancelPisNumbers;
      requestModel.bankCode = selectedBankDetailEntity?.branchKey;
      requestModel.tcCode = selectedBankDetailEntity?.tcCode;
      requestModel.branchName = selectedBankDetailEntity?.branchName;

      for (var element in listAckPisEntity) {
        if (element.acknowledgementSlipName != null ||
            element.selectedAckSlipImage != null) {
          listBankDetailsWithAckSlipModel.add(
            element.ackIndex == null
                ? AckSlipModel(
                    acknowledgementSlip: CommonUtils.getImageToBase64(
                        element.selectedAckSlipImage),
                  )
                : AckSlipModel(
                    ackIndex: element.ackIndex,
                    ackName: element.acknowledgementSlipName),
          );
        }
      }
      requestModel.ackSlips = listBankDetailsWithAckSlipModel;

      List<BankBranchAdjustedReceiptRequestModel>
          listBankBranchAdjustedReceiptRequestModel = [];
      if (isRectify ?? false) {
        toBeAdjustedReceipt?.forEach((element) {
          listBankBranchAdjustedReceiptRequestModel
              .add(BankBranchAdjustedReceiptRequestModel(
            receiptAmount: element.receiptAmount,
            receiptNo: element.receiptNo,
          ));
        });
        requestModel.toBeAdjustedReceipts =
            listBankBranchAdjustedReceiptRequestModel;
      }
    }
    requestModel.receiptDetails = listReceiptDetailsRequestModel;
    return requestModel;
  }

  List<String> getPlaceOfDepositList() {
    final UserInfoEntity userInfoEntity = UserSessionInfo().userInfoEntity;
    if ((paymentMode == kCheque.toUpperCase() ||
        paymentMode == kDD ||
        (userInfoEntity.verticalCode== UserType.cam.name) ||
        (isCashCollectedOffline ?? false) ||
        (userInfoEntity.userType == UserType.cas))) {
      return [kMMFSLBranch];
    } else {
      return [kBank, kMMFSLBranch];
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
    final UserInfoEntity userInfoEntity = UserSessionInfo().userInfoEntity;

    return ((paymentMode == kCheque.toUpperCase() ||
            paymentMode == kDD ||
            (userInfoEntity.verticalCode== UserType.cam.name) ||
            (isCashCollectedOffline ?? false) ||
            (userInfoEntity.userType == UserType.cas)))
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
        listAckPisEntity,
        executiveBranchCode,
        selectedBankDetailEntity,
        toBeAdjustedReceipt,
      ];
}

enum PlaceOfDepositType {
  bank,
  mmfslBranch,
}
