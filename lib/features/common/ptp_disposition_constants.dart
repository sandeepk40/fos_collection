class DispositionConfig {
  static const int kDailyCashCollectionLimit = 199999;
  static const String kDailyCashLimitErrorMessage =
      "Installment amount exceeds daily cash collection limit of ₹. ${kDailyCashCollectionLimit}. Please use any other payment mode other than cash.";
  static const String kDailyCashLimitCollectPaymentErrorMessage =
      "Cash limit of ₹. ${kDailyCashCollectionLimit} has exceeded";
  static const int kFEsOfflineAmountCollectionLimit = 300000; // 3 lacs
  static const int kFEsOfflineNoOfRecipeCollectionLimit = 7;
}

class PtpConfig {
  static const String viewSOASuccessFileName = "Success.html";
  static const String viewSOAContractNotExist = "ContractNotExist.html";
  static const String viewSOAUnderMaintenance = "ContrLvlMainatInProg.html";
  static const int cashDueDayMaxLimit = 2;
  static const int chequeDdDueDayMaxLimit = 4;
}
