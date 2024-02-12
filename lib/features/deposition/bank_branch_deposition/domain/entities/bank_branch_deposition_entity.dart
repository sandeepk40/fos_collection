import "package:database/master/tables/bank_master.dart";
import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../data/model/bank_branch_deposition_request_model.dart";
import "../../data/model/user_mapped_bank_response_model.dart";
import "../../presentation/bloc/bank_branch_deposition_bloc.dart";
import "mapped_bank_detail_entity.dart";

class BankBranchDepositionEntity with EquatableMixin {
  BankBranchDepositionEntity(
      {required this.payInSlipNo,
      required this.payInSlipAmount,
      required this.totalNoOfReceipts,
      required this.paymentMode,
      this.bankBranch,
      this.bankBranchCode,
      this.placeOfDepositType,
      this.listBankMasterDB,
      this.listBankBranchAndCode,
      this.selectedAcknowledgmentSlipImage,
      this.receiptDetails,
      this.listBankDetails,
      this.selectedBankDetail,
      this.latitude,
      this.longitude,
      this.executiveBranchCode});

  final String payInSlipNo;
  final double payInSlipAmount;
  final int totalNoOfReceipts;
  String paymentMode;
  String? bankBranch;
  String? bankBranchCode;
  PlaceOfDepositType? placeOfDepositType;
  List<BankMasterDB>? listBankMasterDB;
  List<String>? listBankBranchAndCode;
  XFile? selectedAcknowledgmentSlipImage;
  List<ReceiptDataEntity>? receiptDetails;
  List<MappedBankDetailEntity>? listBankDetails;
  MappedBankDetailEntity? selectedBankDetail;
  String? latitude;
  String? longitude;
  String? executiveBranchCode;

  BankBranchDepositionEntity copyWith({
    String? payInSlipNo,
    double? payInSlipAmount,
    int? totalNoOfReceipts,
    String? paymentMode,
    String? bankBranch,
    String? bankBranchCode,
    PlaceOfDepositType? placeOfDepositType,
    List<BankMasterDB>? listBankMasterDB,
    List<String>? listBankBranchAndCode,
    XFile? selectedAcknowledgmentSlipImage,
    List<ReceiptDataEntity>? receiptDetails,
    List<MappedBankDetailEntity>? listBankDetails,
    MappedBankDetailEntity? selectedBankDetail,
    String? latitude,
    String? longitude,
    String? executiveBranchCode,
  }) {
    return BankBranchDepositionEntity(
        payInSlipNo: payInSlipNo ?? this.payInSlipNo,
        payInSlipAmount: payInSlipAmount ?? this.payInSlipAmount,
        totalNoOfReceipts: totalNoOfReceipts ?? this.totalNoOfReceipts,
        paymentMode: paymentMode ?? this.paymentMode,
        bankBranch: bankBranch ?? this.bankBranch,
        bankBranchCode: bankBranchCode ?? this.bankBranchCode,
        listBankMasterDB: listBankMasterDB ?? this.listBankMasterDB,
        listBankBranchAndCode:
            listBankBranchAndCode ?? this.listBankBranchAndCode,
        placeOfDepositType: placeOfDepositType ?? this.placeOfDepositType,
        selectedAcknowledgmentSlipImage: selectedAcknowledgmentSlipImage ??
            this.selectedAcknowledgmentSlipImage,
        receiptDetails: receiptDetails ?? this.receiptDetails,
        listBankDetails: listBankDetails ?? this.listBankDetails,
        selectedBankDetail: selectedBankDetail ?? this.selectedBankDetail,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        executiveBranchCode: executiveBranchCode ?? this.executiveBranchCode);
  }

  BankBranchDepositionRequestModel getRequestModel() {
    final BankBranchDepositionRequestModel requestModel =
        BankBranchDepositionRequestModel();
    requestModel.pisNumber = payInSlipNo;
    requestModel.pisAmount = payInSlipAmount;
    requestModel.totalNoOfReceipts = totalNoOfReceipts;
    requestModel.paymentMode = paymentMode.toUpperCase();
    if (placeOfDepositType == PlaceOfDepositType.bank) {
      requestModel.branchName = selectedBankDetail?.branchName;
      requestModel.tcCode = selectedBankDetail?.tcCode;
      requestModel.bankCode = selectedBankDetail?.branchKey;
      requestModel.acknowledgementSlip =
          CommonUtils.getImageToBase64(selectedAcknowledgmentSlipImage);
      requestModel.execBranchCode = executiveBranchCode;
    } else if (placeOfDepositType == PlaceOfDepositType.mmfslBranch) {
      requestModel.branchName = bankBranch;
      requestModel.branchCode = bankBranchCode;
      requestModel.execBranchCode = executiveBranchCode;
    }
    requestModel.placeOfDeposit =
        placeOfDepositType == PlaceOfDepositType.bank ? kBank : kMMFSL;
    requestModel.custName = loggedInUserName;
    requestModel.latitude = latitude;
    requestModel.longitude = longitude;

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
      listReceiptDetailsRequestModel.add(receiptDetailsRequestModel);
    });
    requestModel.receiptDetails = listReceiptDetailsRequestModel;
    return requestModel;
  }

  List<String> getPlaceOfDepositList() {
    if (paymentMode == kCheque.toUpperCase() || paymentMode == kDD) {
      return [kMFFSLBranch];
    } else {
      return [kBank, kMFFSLBranch];
    }
  }

  String getSelectedPlaceOfDeposit() {
    if (placeOfDepositType == PlaceOfDepositType.bank) {
      return kBank;
    } else if (placeOfDepositType == PlaceOfDepositType.mmfslBranch) {
      return kMFFSLBranch;
    } else {
      return "";
    }
  }

  bool isEnablePlaceOfDeposit() {
    return (paymentMode == kCheque.toUpperCase() || paymentMode == kDD)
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
        selectedAcknowledgmentSlipImage,
        receiptDetails,
        listBankDetails,
        selectedBankDetail,
        executiveBranchCode
      ];
}
