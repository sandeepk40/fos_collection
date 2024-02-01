import "../../../core/constants/app_strings.dart";

enum FilterType {
  brokenPTP(kBrokenPTP);

  const FilterType(this.name);

  final String name;
}