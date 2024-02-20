import "../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";

class MasterConfig {
  static bool isConfigUpdated = false;

  static final _MasterDataConfig dataConfig = _MasterDataConfig();
  static final _MasterDispositionDropdown dispositionDropdown =
      _MasterDispositionDropdown();
  static final _MasterPaymentDropdown paymentDropdown =
      _MasterPaymentDropdown();
  static List<NestedConfigDropdown> helpdeskIssueTypesDropDropdownList = [];
}

class _MasterDispositionDropdown {
  List<ConfigurationsDataCommonEntity> personContactedList = [];
  List<ConfigurationsDataCommonEntity> proofOfVisitList = [];
  List<ConfigurationsDataCommonEntity> vehicleWithList = [];
}

class _MasterPaymentDropdown {
  List<String> denominationsList = [];
}

class _MasterDataConfig {
  _MasterDataConfig() {
    kDailyCashLimitErrorMessage =
        "Installment amount exceeds daily cash collection limit of ₹. $kDailyCashCollectionLimit. Please use any other payment mode other than cash.";
    kDailyCashLimitCollectPaymentErrorMessage =
        "Cash limit of ₹. $kDailyCashCollectionLimit has exceeded";
  }
  Map<String, int> autoFinTransactionsCodes = {};
  Map<String, int> finOneTransactionsCodes = {};
  int kDailyCashCollectionLimit = 199999;
  int kFEsOfflineAmountCollectionLimit = 300000;
  int kFEsOfflineNoOfRecipeCollectionLimit = 7;
  String viewSOASuccessFileName = "Success.html";
  String viewSOAContractNotExist = "ContractNotExist.html";
  String viewSOAUnderMaintenance = "ContrLvlMainatInProg.html";
  int cashDueDayMaxLimit = 2;
  int chequeDdDueDayMaxLimit = 4;
  late String kDailyCashLimitErrorMessage;
  late String kDailyCashLimitCollectPaymentErrorMessage;
}

class NestedConfigDropdown {
  final String value;
  final List<NestedConfigDropdown>? children;
  const NestedConfigDropdown({required this.value, this.children});
}
