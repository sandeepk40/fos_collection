import "dart:convert";

import "package:database/master/tables/bank_master.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/model/bank_branch_deposition_response_model.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/model/user_mapped_bank_response_model.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/bloc/bank_branch_deposition_bloc.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

final mappedBankSuccessResponse = json.decode(
    '{"status": "success", "data":[{"branchName": "SBI-AMRAVATI-CURR. 01000005997", "branchKey": 1124,"tcCode": "SBA"},{"branchName": "SBI-AKOLA-C/A-01000005046","branchKey": 1214,"tcCode": "SAK"},{"branchName": "SBI-CHANDRAPUR-C A-01000050386","branchKey": 1703,"tcCode": "SDP"},{"branchName": "SCB-NAGPUR-CMS-OBC","branchKey": 1602,"tcCode": "SNP"},{"branchName": "UBI-NAGPUR-CA-2401010035088","branchKey": 1802,"tcCode": "UNP"}]}');
final mappedBankFailureResponse =
    json.decode('{"status": "failure", "data":[]}');

final userMappedBankResponseModel =
    UserMappedBankResponseModel.fromJson(mappedBankSuccessResponse);

final userMappedBankFailureResponseModel =
    UserMappedBankResponseModel.fromJson(mappedBankFailureResponse);

final listBankMasterDB = [
  BankMasterDB(
    "6e111650-4b11-4f5e-8097-0872e57c9c42",
    bankBranch: "MUMBAI BRANCH",
    bankBranchCode: "10013362",
    bankGroup: "ABU",
    bankName: "ABU DHABI COMMERCIAL BANK",
    neftCode: "ADCB0000001",
  ),
  BankMasterDB(
    "37e7631c-c022-4661-bf55-1d5a66af72aa",
    bankBranch: "MUMBAI KANDIVALI",
    bankBranchCode: "10013423",
    bankGroup: "ALL",
    bankName: "ALLAHABAD BANK",
    neftCode: "ALLA0212112",
  ),
];

final searchString = "MUM";
final requestJSON =
    '{"pisNumber":"123","pisAmount":100,"totalNoOfReceipts":1,"paymentMode":"cash","placeOfDeposit":"MMFSL","branchName":"SBI","custName":"custName","branchCode":"012","bankAccount":"123","longitude":"123.11","latitude":"121.23","receiptDetails":[{"receiptNo":"5550000000927","hpaNo":"A1","receiptAmount":100,"receiptDate":"2020-02-02","customerName":"josh","branch":"SBI","accountType":"FINNONE"}]}';

BankBranchDepositionEntity bankBranchDepositionEntity =
    BankBranchDepositionEntity(
  payInSlipNo: "10000560120231221135119",
  paymentMode: "CASH",
  totalNoOfReceipts: 4,
  payInSlipAmount: 50000,
  latitude: "37.00043",
  longitude: "-172.4372",
  placeOfDepositType: PlaceOfDepositType.bank,
  selectedBankDetail: MappedBankDetailEntity(
      branchName: "SBI-AMRAVATI-CURR. 01000005997",
      branchKey: 1124,
      tcCode: "SBA"),
  receiptDetails: [
    ReceiptDataEntity(
      accountType: "FINNONE",
      branch: "SBI",
      customerName: "Sanjay",
      hpaNo: "A1",
      receiptAmount: 50000,
      receiptDate: "2020-02-02",
      receiptNo: "5550000000927",
    ),
  ],
);

final submitPISSuccessResponse = json.decode('{"status": "success"}');
final submitPISFailureResponse = json.decode(
    '{"status": "error", "errorResponse": {"code": "COL10033","messages": ["Error in calling bank/branch disposition processor"]}}');

BankBranchDepositionResponseModel bankBranchDepositionResponseModel =
    BankBranchDepositionResponseModel.fromJson(submitPISSuccessResponse);
BankBranchDepositionResponseModel bankBranchDepositionFailureResponseModel =
    BankBranchDepositionResponseModel.fromJson(submitPISFailureResponse);
