class AllocatedAccountsConstants {
  static const String kRiskRatingVeryHigh = "Very High Risk";
  static const String kRiskRatingHigh = "High Risk";
  static const String kRiskRatingMedium = "Medium Risk";
  static const String kRiskRatingVeryLow = "Very Low Risk";
  static const String kRiskRatingLow = "Low Risk";
  static const String kPackageName = "fos_collection";
  // static const String kAllocatedAccounts = "Allocated Accounts";
  static const String kDisposalLossAmount = "DL Amount:";
  static const String kOverdueDemand = "Overdue Demand:";
  static const String kCurrentDemand = "Current Demand:";
  static const String kDueDate = "Due Date";
  static const String kOpeningDPD = "Opening DPD";
  static const String kCurrentDPD = "Current DPD";
  static const String kBadDebtDate = "BD Date";
  static const String kDlDate = "DL Date";
  static const String kLastEmiDate = "Last EMI Date";
  static const String kHpa = "HPA:";
  static const String kCcReferred = "CC Referred";
  // static const String kCases = "Cases";
  static const String kSortBy = "Sort by";
  static const String kFilter = "Filter";
  static const int kPageSize = 10;
  static const String kVeryLowRisk = "very low";
  static const String kLowRisk = "low";
  static const String kMediumRisk = "medium";
  static const String kHighRisk = "high";
  static const String kVeryHighRisk = "very high";
  static const int kDefaultCaseValue = 0;
  static const int kDefaultValueOne = 1;
  static const String kNoDataFound = "No Data Found";
  static const String kNoRecordFound = "No records found";
  static const String kNoResultFound = "No result found for ";
  static const String kBackButtonLabel = "backButton";
  static const String kSearchIconLabel = "searchIcon";
  static const String kMenuIconLabel = "menuIcon";
  static const String kLastSyncOn = "Last Sync on :";
  static const String kCurrentlyYouAreOffline =
      "Currently you are in an Offline Mode.";
  static const String kSearchFieldHintText = "Search using HPA & Vehicle no.";
  static const String kSearchRegXText = "[0-9a-zA-Z]";
  static const String kAlphaNumericRegXText = "[0-9a-zA-Z ]";
  static const String kSearchWidgetSearchIconKey = "search_widget_search_icon";
  static const String kSearchWidgetXIconKey = "search_widget_x_icon";
  static const double kSize50 = 50;
  static const int kMaxLength15 = 15;
  static const String CollectionStatusText = "CollectionStatus";
  static const String AllocatedAccountSearchResultText1 = "results";
  static const String AllocatedAccountSearchResultText2 = "found for";
  static const String SortByText = "sortBy";
  static const int SortOptionViewTypeIndex = 2;
  static const String kCallStarted = "STARTED";
  static const String kCallCompleted = "COMPLETED";
  static const int kFrequencyForPeriodicCall = 20;
  // static const String kCallInProgress = "Call In Progress";
  static const Map<String, String> sortQueryMap = {
    "Due date (Ascending)": "Duedate",
    "Due day (Ascending)": "Dueday",
    "Ageing (High to low)": "Ageing",
    "Total Overdue Amount (High to low)": "TotalOverdueAmt"
  };
  static const Map<String, String> sortOrderMap = {
    "Duedate": "asc",
    "Dueday": "asc",
    "Ageing": "desc",
    "TotalOverdueAmt": "desc"
  };
}
