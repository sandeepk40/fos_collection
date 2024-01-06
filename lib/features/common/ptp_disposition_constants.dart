class DispositionConfig {
  static const int kDailyCashCollectionLimit = 200000;
  static const String kDailyCashLimitErrorMessage =
      "Installment amount exceeds daily cash collection limit of ₹. ${kDailyCashCollectionLimit}. Please use any other payment mode other than cash.";
  static const int kFEsOfflineAmountCollectionLimit = 300000; // 3 lacs
  static const int kFEsOfflineNoOfRecipeCollectionLimit = 7;
}

class PtpConfig {
  static const String viewSOASuccessFileName = "Success.html";
  static const String viewSOAContractNotExist = "ContractNotExist.html";
  static const int kCashDueDayMaxLimit = 2;
  static const int kChequeDdDueDayMaxLimit = 4;
  static const String kDepositRestrictMsg =
      "Please complete\ndeposition to proceed";

  static const String kCashDueDayErrorMessage =
      'Since cash was not deposited within $kCashDueDayMaxLimit days, the "Collect Payment" functionality is blocked.';
  static const String kChequeDdDueDayErrorMessage =
      'Since Cheques/DDs were not deposited within $kChequeDdDueDayMaxLimit days, the "Collect Payment" functionality is blocked.';
  static const String kDueDayErrorMessage =
      'Since Cash/Cheque/DD was not deposited within $kCashDueDayMaxLimit days, the "Collect Payment" functionality is blocked.';
}
