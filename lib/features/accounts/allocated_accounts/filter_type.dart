import "../../../core/constants/app_strings.dart";

enum FilterType {
  brokenPTP(kBrokenPTP),
  is30Plus6MOBContracts(k30PlusMonthOnBook),
  ffContracts(kForwardFlow);

  const FilterType(this.name);

  final String name;
}