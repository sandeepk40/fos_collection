class AllocatedAccountsConstants {
  static const String kRiskRatingVeryHigh = "Very High Risk";
  static const String kRiskRatingHigh = "High Risk";
  static const String kRiskRatingMedium = "Medium Risk";
  static const String kRiskRatingVeryLow = "Very Low Risk";
  static const String kRiskRatingLow = "Low Risk";
  static const String kPackageName = "fos_collection";
  static const String kSortBy = "Sort by";
  static const String kFilterByFE = "FE";
  static const String kFilter = "Filter";
  static const int kPageSize = 10;
  static const String kVeryLowRisk = "very low";
  static const String kLowRisk = "low";
  static const String kMediumRisk = "medium";
  static const String kHighRisk = "high";
  static const String kVeryHighRisk = "very high";
  static const int kDefaultCaseValue = 0;
  static const int kDefaultValueOne = 1;
  static const String kBackButtonLabel = "backButton";
  static const String kSearchIconLabel = "searchIcon";
  static const String kMenuIconLabel = "menuIcon";
  static const String kSearchRegXText = "[0-9a-zA-Z]";
  static const String kAlphaNumericRegXText = "[0-9a-zA-Z ]";
  static const String kAlphaRegXText = r"^[a-zA-Z]+$";
  static const String kMobileNumberRegXText = r"^[0-9]{10}$";
  static const String kSearchWidgetSearchIconKey = "search_widget_search_icon";
  static const String kSearchWidgetXIconKey = "search_widget_x_icon";
  static const double kSize50 = 50;
  static const int kMaxLength15 = 15;
  static const String kCollectionStatusText = "CollectionStatus";
  static const String kSortByText = "sortBy";
  static const int kSortOptionViewTypeIndex = 2;
  static const int kFocusCustomerOptionViewTypeIndex = 3;
  static const String kCallStarted = "STARTED";
  static const String kCallCompleted = "COMPLETED";
  static const int kFrequencyForPeriodicCall = 20;
  static const kPackage = "com.fos.demon";

  static const Map<String, String> sortQueryMap = {
    "Due date (Ascending)": "Duedate",
    "Due day (Ascending)": "Dueday",
    "Ageing (High to low)": "Ageing",
    "Total Overdue Amount (High to low)": "TotalOverdueAmt",
    "AUM (High to Low)": "AUM",
  };
  static const Map<String, String> sortOrderMap = {
    "Duedate": "asc",
    "Dueday": "asc",
    "Ageing": "desc",
    "TotalOverdueAmt": "desc",
    "AUM": "desc",
  };
}
