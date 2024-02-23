import "user/domain/entities/user_info_entity.dart";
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
  List<NestedConfigDropdown> autoFinTransactionList = [
    NestedConfigDropdown(value: "Installment amount"),
    NestedConfigDropdown(value: "AIC"),
    NestedConfigDropdown(value: "Legal charges"),
    NestedConfigDropdown(value: "Cheque return charges"),
    NestedConfigDropdown(value: "Vehicle release charges"),
    NestedConfigDropdown(value: "Cash handling charges"),
    NestedConfigDropdown(value: "Insurance", children: [
      NestedConfigDropdown(value: "MLS"),
      NestedConfigDropdown(value: "MAS"),
      NestedConfigDropdown(value: "Motor"),
    ]),
    NestedConfigDropdown(value: "Travel debt"),
  ];
  List<NestedConfigDropdown> finOneTransactionList = [
    NestedConfigDropdown(value: "Total overdue amount"),
    NestedConfigDropdown(value: "Insurance", children: [
      NestedConfigDropdown(value: "MLS"),
      NestedConfigDropdown(value: "MAS"),
      NestedConfigDropdown(value: "Motor"),
    ]),
    NestedConfigDropdown(value: "Travel debt"),
  ];
}

class _MasterDataConfig {
  Map<String, int> autoFinTransactionsCodes = {};
  Map<String, int> finOneTransactionsCodes = {};
  int kDailyCashCollectionLimit = 199999;
  int kFEsOfflineAmountCollectionLimit = 300000;
  int kFEsOfflineNoOfRecipeCollectionLimit = 7;
  int kTravelDebtExceedLimit = 500;
  String viewSOASuccessFileName = "Success.html";
  String viewSOAContractNotExist = "ContractNotExist.html";
  String viewSOAUnderMaintenance = "ContrLvlMainatInProg.html";
  int cashDueDayMaxLimit = 2;
  int chequeDdDueDayMaxLimit = 4;
  List<DashboardDataEntity> dashboardDataEntities = [];
}

class NestedConfigDropdown {
  final String value;
  final List<NestedConfigDropdown>? children;

  const NestedConfigDropdown({required this.value, this.children});
}

enum DashboardItem {
  performance,
  myTask,
}

enum DashboardItemFormat {
  percentage,
  amount,
}

class DashboardDataValueEntity {
  final String? key;
  final String? value;
  final DashboardItemFormat? format;

  const DashboardDataValueEntity(
      {required this.key, required this.value, this.format});
}

class DashboardDataEntity {
  final DashboardItem item;
  final UserType usertype;
  final List<DashboardDataValueEntity> values;

  const DashboardDataEntity(
      {required this.item, required this.usertype, required this.values});
}
