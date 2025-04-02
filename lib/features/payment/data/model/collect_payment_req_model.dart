import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:realm/realm.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../../../core/utils/file_handler/file_handler.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../../../../core/utils/date_time_helper.dart" as date_time_helper;
class CollectPaymentRequestMapper {
  late FileHandler fileHandler;

  CollectPaymentRequestMapper({required this.fileHandler});

  // Not used in ptp -> addressVisitied, numberContacted
  // Value already getting in ptp -> paymentMode, mobileNumber
  static String isCashCollectedOfflineKey = "isCashCollectedOffline";
  static String mobileNumberKey = "mobileNumber";
  static String paymentModeKey = "paymentMode";

  static String transactionDetailsKey =
      "transactionDetails"; // transactionType, insuranceType, amountTobeCollected
  static String transactionTypeCodeKey = "transactionTypeCode";
  static String transactionTypeDescKey = "transactionTypeDesc";
  static String insuranceTypeKey = "insuranceType";
  static String amountTobeCollectedKey = "amountTobeCollected";
  static String dueAmount = "dueAmount";

  static String denominationDetailsKey =
      "denominationDetails"; // value, count, Amount

  static String valueKey = "denominationValue";
  static String countKey = "quantity";
  static String amountKey = "amount";

  static String accountHolderNameKey = "accountHolderName";
  static String accountNumberKey = "accountNumber";
  static String chequeNumberKey = "chequeNumber";
  static String chequeDateKey = "chequeDate";
  static String ifscCodeKey = "ifscCode";
  static String bankNameKey = "bankName";
  static String receiptNoKey = "receiptNo";
  static String branchNameKey = "branchName";
  static String branchIdKey = "branchId";
  static String ddNumberKey = "ddNumber";
  static String ddDateKey = "ddDate";
  static String loanAccountTypeKey = "loanAccountType";
  static String totalNoOfCoinsAndNotesKey = "totalNoOfCoinsAndNotes";
  static String totalReceivedAmountKey = "totalReceivedAmount";
  static String totalTransactionAmountKey = "totalTransactionAmount";
  static String amountToBeReturnedKey = "amountToBeReturned";
  static String loanAccountBranchCodeKey = "branchCode";
  static String depositorNameKey = "depositorName";
  static String depositorMobileNumberKey = "depositorMobileNumber";
  static String customerStateKey = "customerState";
  static String sourceOfFund = "sourceOfFund";
  static String sofFinnonecode = "sofFinnoneCode";
  static String sofDesc = "sofDesc";
  static String receiptDate = "receiptDate";

  // Need to confirm
  static String totalOverdueAmountKey = "totalOverdueAmount";

  static String primaryContactNo = "primaryContactNo";

  static Map<String, dynamic> toJson(CollectionPaymentEntity paymentEntity) {
    var collectPaymentMap = paymentEntity.recordPtpEntity.toJson();
    String selectSubDispositionType =
        paymentEntity.recordPtpEntity.selectSubDispositionEntity?.name ?? "";
    collectPaymentMap[primaryContactNo] = CommonUtils.getPrimaryContactNumber(
      paymentEntity.recordPtpEntity.allocatedAccountEntity?.contactNumberList ??
          [],
    );
    if (selectSubDispositionType == kCash) {
      collectPaymentMap[isCashCollectedOfflineKey] = false;
      collectPaymentMap[totalNoOfCoinsAndNotesKey] =
          paymentEntity.totalNoteAndCoins;
      collectPaymentMap[totalReceivedAmountKey] =
          paymentEntity.totalReceivedAmount;
      collectPaymentMap[amountToBeReturnedKey] =
          paymentEntity.amountToBeReturned;
      List<Map<String, dynamic>> listDenominationDetails = [];
      paymentEntity.denominationList?.forEach(
        (element) {
          Map<String, dynamic> denominationDetails = {
            valueKey: element.value,
            countKey: element.quantity,
            amountKey: element.total,
          };
          listDenominationDetails.add(denominationDetails);
        },
      );

      if (listDenominationDetails.isNotEmpty) {
        collectPaymentMap[denominationDetailsKey] = listDenominationDetails;
      }
    } else {
      if (selectSubDispositionType == kDD) {
        collectPaymentMap[ddNumberKey] = paymentEntity.ddNumber;
        collectPaymentMap[ddDateKey] = paymentEntity.calenderDate;
      } else if (selectSubDispositionType == kCheque) {
        collectPaymentMap[chequeNumberKey] = paymentEntity.chequeNumber;
        collectPaymentMap[chequeDateKey] = paymentEntity.calenderDate;
      }
      collectPaymentMap[accountHolderNameKey] = paymentEntity.accountHolderName;
      collectPaymentMap[accountNumberKey] = paymentEntity.accountNumber;
      collectPaymentMap[ifscCodeKey] = paymentEntity.ifsc;
      collectPaymentMap[bankNameKey] = paymentEntity.bankName;
      collectPaymentMap[branchNameKey] = paymentEntity.branchName;
    }
    collectPaymentMap[branchIdKey] = paymentEntity.branchId;
    collectPaymentMap[loanAccountBranchCodeKey] = paymentEntity
        .recordPtpEntity.allocatedAccountEntity?.loanAccountBranchCode;

    List<Map<String, dynamic>> listTransactionDetails = [];
    paymentEntity.transactionList?.forEach(
      (element) {
        Map<String, dynamic> transactionDetail = {
          transactionTypeCodeKey: CommonUtils.getTransactionCode(
              type: element.children?.isNotEmpty == true
                  ? element.selectedChildName ?? ""
                  : element.name,
              accountType: paymentEntity
                      .recordPtpEntity.allocatedAccountEntity?.accountType ??
                  ""),
          transactionTypeDescKey: element.name,
          insuranceTypeKey: element.children?.isNotEmpty == true
              ? element.selectedChildName
              : "",
          amountTobeCollectedKey: element.value,
          dueAmount: element.dueAmount ?? 0,
        };
        listTransactionDetails.add(transactionDetail);
      },
    );
    if (listTransactionDetails.isNotEmpty) {
      collectPaymentMap[transactionDetailsKey] = listTransactionDetails;
    }

    if (paymentEntity.recordPtpEntity.allocatedAccountEntity?.accountType ==
        kAutofin) {
      collectPaymentMap[depositorNameKey] = paymentEntity.depositorName;
      collectPaymentMap[depositorMobileNumberKey] =
          paymentEntity.depositorMobileNumber;
      collectPaymentMap[customerStateKey] = paymentEntity.customerState;
    }

    collectPaymentMap[totalTransactionAmountKey] =
        paymentEntity.totalTransactionAmount;
    collectPaymentMap[receiptNoKey] =
        int.parse(paymentEntity.paymentReceiptNumber ?? "0");
    collectPaymentMap[loanAccountTypeKey] =
        paymentEntity.recordPtpEntity.allocatedAccountEntity?.accountType;
    collectPaymentMap[totalOverdueAmountKey] =
        CommonUtils.computeTotalOverDueAmount(paymentEntity.recordPtpEntity);
    collectPaymentMap[mobileNumberKey] =
        paymentEntity.recordPtpEntity.contactNumberText;
    collectPaymentMap[paymentModeKey] = paymentEntity
        .recordPtpEntity.selectSubDispositionEntity?.name
        .toUpperCase();
    if (paymentEntity.isSourceOfFundEnable ?? false) {
      collectPaymentMap[sourceOfFund] = {
        sofFinnonecode: paymentEntity.sourceOfFundEntity?.code ?? "",
        sofDesc: paymentEntity.sourceOfFundEntity?.value ?? "",
      };
    }

    return collectPaymentMap;
  }

  Future<Map<String, dynamic>> toJsonFromOffline({
    required CollectPaymentDB dbModel,
    // required String receiptNo,
  }) async {
    var recordPtpDB = dbModel.recordPtpDB;
    if (recordPtpDB == null) {
      return {};
    }
    var collectPaymentMap =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .toJson(dbModel: recordPtpDB);
    collectPaymentMap[primaryContactNo] = dbModel.primaryContactNo;
    // This only for offline
    collectPaymentMap[isCashCollectedOfflineKey] = true;

    // Cash
    if (dbModel.totalNoOfCoinsAndNotes != null) {
      collectPaymentMap[totalNoOfCoinsAndNotesKey] =
          dbModel.totalNoOfCoinsAndNotes;
    }
    if (dbModel.totalReceivedAmount != null) {
      collectPaymentMap[totalReceivedAmountKey] = dbModel.totalReceivedAmount;
    }
    if (dbModel.amountToBeReturned != null) {
      collectPaymentMap[amountToBeReturnedKey] = dbModel.amountToBeReturned;
    }

    List<Map<String, dynamic>> listDenominationDetails = [];
    for (var element in dbModel.denominations) {
      Map<String, dynamic> denominationDetails = {
        valueKey: element.denominationValue,
        countKey: element.quantity,
        amountKey: element.amount,
      };
      listDenominationDetails.add(denominationDetails);
    }

    if (listDenominationDetails.isNotEmpty) {
      collectPaymentMap[denominationDetailsKey] = listDenominationDetails;
    }

    // DD
    if (dbModel.ddNumber != null) {
      collectPaymentMap[ddNumberKey] = dbModel.ddNumber;
    }
    if (dbModel.ddDate != null) {
      collectPaymentMap[ddDateKey] = dbModel.ddDate;
    }
    // Cheque
    if (dbModel.chequeNumber != null) {
      collectPaymentMap[chequeNumberKey] = dbModel.chequeNumber;
    }
    if (dbModel.chequeDate != null) {
      collectPaymentMap[chequeDateKey] = dbModel.chequeDate;
    }

    // DD // Cheque
    if (dbModel.accountHolderName != null) {
      collectPaymentMap[accountHolderNameKey] = dbModel.accountHolderName;
    }
    if (dbModel.accountNumber != null) {
      collectPaymentMap[accountNumberKey] = dbModel.accountNumber;
    }
    if (dbModel.ifscCode != null) {
      collectPaymentMap[ifscCodeKey] = dbModel.ifscCode;
    }
    if (dbModel.bankName != null) {
      collectPaymentMap[bankNameKey] = dbModel.bankName;
    }
    if (dbModel.branchId != null) {
      collectPaymentMap[branchIdKey] = dbModel.branchId;
    }
    if (dbModel.branchName != null) {
      collectPaymentMap[branchNameKey] = dbModel.branchName;
    }

    List<Map<String, dynamic>> listTransactionDetails = [];
    for (var element in dbModel.transactions) {
      Map<String, dynamic> transactionDetail = {
        transactionTypeCodeKey: element.transactionTypeCode,
        transactionTypeDescKey: element.transactionTypeDesc,
        insuranceTypeKey: element.insuranceType,
        amountTobeCollectedKey: element.transactionAmount,
        dueAmount: element.dueAmount
      };
      listTransactionDetails.add(transactionDetail);
    }
    if (listTransactionDetails.isNotEmpty) {
      collectPaymentMap[transactionDetailsKey] = listTransactionDetails;
    }
    // Common
    if (dbModel.totalTransactionAmount != null) {
      collectPaymentMap[totalTransactionAmountKey] =
          dbModel.totalTransactionAmount;
    }
    var receiptNo = int.tryParse(dbModel.receiptNo ?? "");
    if (receiptNo != null) {
      collectPaymentMap[receiptNoKey] = receiptNo;
    }
    if (dbModel.loanAccountType != null) {
      collectPaymentMap[loanAccountTypeKey] = dbModel.loanAccountType;
    }
    if (dbModel.loanAccountType != null &&
        dbModel.loanAccountType == kAutofin) {
      collectPaymentMap[depositorNameKey] = dbModel.depositorName;
      collectPaymentMap[depositorMobileNumberKey] =
          dbModel.depositorMobileNumber;
      collectPaymentMap[customerStateKey] = dbModel.customerState;
    }
    if (dbModel.totalOverdueAmount != null) {
      collectPaymentMap[totalOverdueAmountKey] = dbModel.totalOverdueAmount;
    }
    if (dbModel.mobileNumber != null) {
      collectPaymentMap[mobileNumberKey] = dbModel.mobileNumber;
    }
    if (dbModel.paymentMode != null) {
      collectPaymentMap[paymentModeKey] = dbModel.paymentMode;
    }
    if (dbModel.loanAccountBranchCode != null) {
      collectPaymentMap[loanAccountBranchCodeKey] =
          dbModel.loanAccountBranchCode;
    }
    collectPaymentMap[receiptDate] = dbModel.recieptDate;
    return collectPaymentMap;
  }

  Future<CollectPaymentDB> createCollectPayment(
      {required CollectionPaymentEntity paymentEntity}) async {
    //TODO: Need to check implementation
    var collectPaymentMap = CollectPaymentRequestMapper.toJson(paymentEntity);

    var recordPtpDB = await RecordPtpRequestMapper(fileHandler: fileHandler)
        .createRecordPtp(recordPtpEntity: paymentEntity.recordPtpEntity);

    return CollectPaymentDB(ObjectId().toString(),
        primaryContactNo: collectPaymentMap[primaryContactNo],
        recordPtpDB: recordPtpDB,
        totalOverdueAmount: collectPaymentMap[totalOverdueAmountKey] as double?,
        mobileNumber: collectPaymentMap[mobileNumberKey] as String?,
        totalNoOfCoinsAndNotes:
            collectPaymentMap[totalNoOfCoinsAndNotesKey] as int?,
        totalReceivedAmount:
            collectPaymentMap[totalReceivedAmountKey] as double?,
        amountToBeReturned: collectPaymentMap[amountToBeReturnedKey] as double?,
        accountHolderName: collectPaymentMap[accountHolderNameKey] as String?,
        accountNumber: collectPaymentMap[accountNumberKey] as String?,
        chequeNumber: collectPaymentMap[chequeNumberKey] as String?,
        chequeDate: collectPaymentMap[chequeDateKey] as String?,
        ifscCode: collectPaymentMap[ifscCodeKey] as String?,
        bankName: collectPaymentMap[bankNameKey] as String?,
        branchId: collectPaymentMap[branchIdKey] as String?,
        branchName: collectPaymentMap[branchNameKey] as String?,
        ddNumber: collectPaymentMap[ddNumberKey] as String?,
        ddDate: collectPaymentMap[ddDateKey] as String?,
        depositorMobileNumber:
            collectPaymentMap[depositorMobileNumberKey] as String?,
        depositorName: collectPaymentMap[depositorNameKey] as String?,
        customerState: collectPaymentMap[customerStateKey] as String?,
        totalTransactionAmount:
            collectPaymentMap[totalTransactionAmountKey] as double?,
        loanAccountType: collectPaymentMap[loanAccountTypeKey] as String?,
        transactions: createTransactions(
            collectPaymentMap[transactionDetailsKey]
                    as List<Map<String, dynamic>>? ??
                []),
        denominations: createDenominations(
            collectPaymentMap[denominationDetailsKey]
                    as List<Map<String, dynamic>>? ??
                []),
        paymentMode: collectPaymentMap[paymentModeKey] as String?,
        receiptNo:
            (collectPaymentMap[receiptNoKey] as int?)?.toString() ?? null,
        loanAccountBranchCode:
            collectPaymentMap[loanAccountBranchCodeKey] as String?,
        recieptDate: date_time_helper.DateTimeHelper.getCurrentCreationDate());
  }

  List<CollectPaymentTransactionDB> createTransactions(
      List<Map<String, dynamic>> list) {
    List<CollectPaymentTransactionDB> transactionList = [];
    for (var map in list) {
      transactionList.add(
        CollectPaymentTransactionDB(
          ObjectId(),
          (map[transactionTypeDescKey] as String?) ?? "",
          (map[transactionTypeCodeKey] as int?) ?? 0,
          (map[amountTobeCollectedKey] as double?) ?? 0,
          dueAmount: (map[dueAmount] as double?) ?? 0,
          insuranceType: map[insuranceTypeKey] as String?,
        ),
      );
    }
    return transactionList;
  }

  List<CollectPaymentDenominationDB> createDenominations(
      List<Map<String, dynamic>> list) {
    List<CollectPaymentDenominationDB> denominationList = [];
    for (var map in list) {
      denominationList.add(
        CollectPaymentDenominationDB(
          ObjectId(),
          (map[valueKey] as String?) ?? "0",
          (map[countKey] as int?) ?? 0,
          (map[amountKey] as double?) ?? 0,
        ),
      );
    }
    return denominationList;
  }

  Future<PaymentHistoryDB> createPaymentHistory(
      {required CollectPaymentDB collectPayment}) async {
    String? instrumentNo;
    String? instrumentDate;
    var paymentMode = collectPayment.paymentMode;
    if (paymentMode != null) {
      if (paymentMode.toLowerCase() == kDD.toLowerCase()) {
        instrumentNo = collectPayment.ddNumber;
        instrumentDate =
            DateTimeHelper.getFormatDateForCollectPaymentToPaymentHistoryDB(
                collectPayment.ddDate);
      } else if (paymentMode.toLowerCase() == kCheque.toLowerCase()) {
        instrumentNo = collectPayment.chequeNumber;
        instrumentDate =
            DateTimeHelper.getFormatDateForCollectPaymentToPaymentHistoryDB(
                collectPayment.chequeDate);
      }
    }
    var paymentDateStr =
        DateTimeHelper.getFormatDateForPaymentHistoryDB(DateTime.now());
    return PaymentHistoryDB(
      ObjectId(),
      receiptNo: collectPayment.receiptNo,
      // paymentId: null, // Don't have it in offline
      amount: collectPayment.totalTransactionAmount,
      paymentDate: paymentDateStr,
      // Don't have it in offline
      paymentMode: collectPayment.paymentMode?.toUpperCase(),
      mobileNo: collectPayment.mobileNumber,
      instrumentNo: instrumentNo,
      instrumentDate: instrumentDate,
      ifscCode: collectPayment.ifscCode,
      denominationList: collectPayment.denominations
          .toList()
          .map((e) => PaymentDenominationDB(
                e.id,
                denominationValue: e.denominationValue,
                quantity: e.quantity,
                total: e.amount,
              ))
          .toList(),
      transactionDetails: collectPayment.transactions
          .toList()
          .map((e) => PaymentTransactionDetailDB(
                e.id,
                transactionType: e.transactionTypeDesc,
                transactionAmount: e.transactionAmount,
                insurance: e.insuranceType,
              ))
          .toList(),
    );
  }
}
