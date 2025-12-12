import "user/domain/entities/user_info_entity.dart";
import "../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";

class MasterConfig {
  static bool isConfigUpdated = false;
  static bool isClaimsConfigUpdated = false;

  static final dataConfig = _MasterDataConfig();
  static final dispositionDropdown = _MasterDispositionDropdown();
  static final paymentDropdown = _MasterPaymentDropdown();
  static List<NestedConfigDropdown> helpdeskIssueTypesDropDropdownList = [];
  static List<NestedConfigDropdown> businessHelpdeskIssueTypesDropDropdownList =
      [];
  static final _MasterClaimsDropdown masterClaimsDropdown =
      _MasterClaimsDropdown();
}

class _MasterClaimsDropdown {
  List<String> modeOfTravel = [];
  List<String> visitPurpose = [];
  List<NestedConfigDropdown> purpose = [];
}

class _MasterDispositionDropdown {
  List<ConfigurationsDataCommonEntity> personContactedList = [];
  List<ConfigurationsDataCommonEntity> proofOfVisitList = [];
  List<ConfigurationsDataCommonEntity> vehicleWithList = [];
  List<ConfigurationsDataCommonEntity> collateralWithList = [];
}

class _MasterPaymentDropdown {
  List<String> denominationsList = [];
  List<NestedConfigDropdown> autoFinTransactionList = [];
  List<NestedConfigDropdown> finOneTransactionList = [];
  List<NestedConfigDropdown> autoFinCashBadDebtTransactioList = [];
  List<NestedConfigDropdown> autoFinChequeBadDebtTransactioList = [];
  List<NestedConfigDropdown> autoFinDynamicQRBadDebtTransactioList = [];
  List<NestedConfigDropdown> autoFinDDBadDebtTransactioList = [];
  List<NestedConfigDropdown> autoFinCashDisposalLossTransactionList = [];
  List<NestedConfigDropdown> autoFinChequeDisposalLossTransactionList = [];
  List<NestedConfigDropdown> autoFinDDDisposalLossTransactionList = [];
  List<NestedConfigDropdown> autoFinDynamicQRDisposalLossTransactionList = [];
  List<NestedConfigDropdown> autoFinCashTransactionList = [];
  List<NestedConfigDropdown> autoFinChequeTransactionList = [];
  List<NestedConfigDropdown> autoFinDDTransactionList = [];
  List<NestedConfigDropdown> autoFinDynamicQRTransactionList = [];
  List<NestedConfigDropdown> finOneCashTransactionList = [];
  List<NestedConfigDropdown> finOneChequeTransactionList = [];
  List<NestedConfigDropdown> finOneDDTransactionList = [];
  List<NestedConfigDropdown> finOneDynamicQRTransactionList = [];
  List<NestedConfigDropdown> finOneNonDueCashTransactionList = [];
  List<NestedConfigDropdown> finOneNonDueChequeTransactionList = [];
  List<NestedConfigDropdown> finOneNonDueDDTransactionList = [];
  List<NestedConfigDropdown> finOneNonDueDynamicQRTransactionList = [];
}

class _MasterDataConfig {
  Map<String, int> autoFinTransactionsCodes = {};
  Map<String, int> finOneTransactionsCodes = {};
  int kDailyCashCollectionLimit = 199999;
  int kFEsOfflineAmountCollectionLimit = 300000;
  int kFEsOfflineNoOfRecipeCollectionLimit = 7;
  int kTravelDebtExceedLimit = 500;
  int kTravelDebitExceed200Limit = 200;
  String viewSOASuccessFileName = "Success.html";
  String viewSOAContractNotExist = "ContractNotExist.html";
  String viewSOAUnderMaintenance = "ContrLvlMainatInProg.html";
  int offlineUsageLockDays = 2;
  int kAddCommentsMaxLength = 500;
  int kAddressMaxLength = 500;
  int kPhoneNumberMaxLength = 10;
  int kNextPTPFollowDaysValue = 8;
  List<DashboardDataEntity> dashboardDataEntities = [];
  List<NestedConfigDropdown> souceOfFund = [];
  List<String> nonCustomerVisitType = [];
  List<PennyDropAndNameMatchingEntity> pennyDropNameMatchingEntities = [];
  double nachUpiInstallmentAmountLimit = 15000;
  List<String> nachRectifiableRejectReasonList = [];
  List<String> nachNonRectifiableRejectReasonList = [];
}

class NestedConfigDropdown {
  final String value;
  final List<NestedConfigDropdown>? children;
  final String? code;

  const NestedConfigDropdown({required this.value, this.children, this.code});
}

enum DashboardItem {
  performance,
  myTask,
}

enum DashboardItemFormat {
  percentage,
  amount,
  yesOrNo,
  invalid,
  outOf,
  distance,
  checkBox,
  none,
  string,
}

enum ScreenType {
  landing,
  dashboard,
  common,
}

class DashboardDataValueEntity {
  final String? key;
  final String? value;
  final DashboardItemFormat format;

  const DashboardDataValueEntity({
    required this.key,
    required this.value,
    this.format = DashboardItemFormat.none,
  });
}

class DashboardDataEntity {
  final DashboardItem item;
  final UserType usertype;
  final UserAccessType userMode;
  final ScreenType screenType;
  final List<DashboardDataValueEntity> values;

  const DashboardDataEntity(
      {required this.item,
      required this.usertype,
      this.userMode = UserAccessType.fieldExecutive,
      this.screenType = ScreenType.landing,
      required this.values});
}

class PennyDropAndNameMatchingEntity {
  final int lowerLimit;
  final int higherLimit;
  final String? nameMatchRange;

  const PennyDropAndNameMatchingEntity(
      {required this.lowerLimit,
      required this.higherLimit,
      required this.nameMatchRange});
}
