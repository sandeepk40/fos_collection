import "../../../core/constants/app_strings.dart";

enum FilterEnum {
  brokenPTP(kBrokenPTP),
  is30Plus6MOBContracts(k30PlusMonthOnBook),
  ageing1FF(kOneAsString),
  ageing2FF(kTwoAsString),
  ageing3FF(kThreeAsString),
  ageing4to12FF(kFourToTwelve),
  lastPlusCurrentMonthUnpaid(kUnpaidLastAndCurrent),
  stage3Contracts(kStage3Contracts),
  ffContracts(kForwardFlow);

  const FilterEnum(this.name);

  final String name;
}