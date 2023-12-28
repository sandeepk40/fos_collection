class DispositionConfig {
  static const int kDailyCashCollectionLimit = 200000;
  static const String kDailyCashLimitErrorMessage =
      "Installment amount exceeds daily cash collection limit of ₹. ${kDailyCashCollectionLimit}. Please use any other payment mode other than cash.";
}

class PtpConfig {
  static const String viewSOASuccessFileName = "Success.html";
  static const String viewSOAContractNotExist = "ContractNotExist.html";
}
