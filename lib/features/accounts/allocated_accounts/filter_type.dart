import "../../../core/constants/app_strings.dart";

enum FilterType {
  brokenPTP(kBrokenPTP),
  is30Plus6MOBContracts(k30PlusMonthOnBook),
  ageing1FF(kAgeing1FF),
  ageing2FF(kAgeing2FF),
  ageing3FF(kAgeing3FF),
  ageing4to12FF(kAgeing4to12FF),
  lastPlusCurrentMonthUnpaid(kUnpaidLastAndCurrent),
  stage3Contracts(kStage3Contracts),
  ffContracts(kForwardFlow);

  const FilterType(this.name);

  final String name;
}