import "../../../core/constants/app_strings.dart";

enum FilterEnum {
  brokenPTP(kBrokenPTP),
  is30Plus6MOBContracts(k30PlusMonthOnBook),
  ffContracts(kForwardFlow),
  isAgeing1FF(kIsAgeing1FF),
  isAgeing2FF(kIsAgeing2FF),
  isAgeing3FF(kIsAgeing3FF),
  isAgeing412FF(kIsAgeing412FF),
  isStage3contract(kIsStage3contract),
  isLastCurrentMonthUnpaid(kIsLastCurrentMonthUnpaid);

  const FilterEnum(this.name);

  final String name;
}