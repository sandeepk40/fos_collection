import "../../../core/constants/app_strings.dart";

enum FilterType {
  brokenPTP(kBrokenPTP),
  is30Plus6MOBContracts(k30PlusMonthOnBook),
  ageing1FF("1"),
  ageing2FF("2"),
  ageing3FF("3"),
  ageing4to12FF("4-12"),
  ffContracts(kForwardFlow);

  const FilterType(this.name);

  final String name;
}