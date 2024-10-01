import "../../../core/constants/app_strings.dart";

enum FilterEnum {
  brokenPTP(kBrokenPTP),
  threeBrokenPTP(kIs3BrokenPTP),
  thirtyPlus6MOBContracts(k30PlusMonthOnBook),
  ffContracts(kForwardFlow),
  ageing1FF(kIsAgeing1FF),
  ageing2FF(kIsAgeing2FF),
  ageing3FF(kIsAgeing3FF),
  ageing412FF(kIsAgeing412FF),
  unpaidCCcases(kUnpaidCCcases),
  repoStock(kRepoStock),
  settlementRequest(kSettlementRequest),
  visitRequests(kVisitRequests),
  repoSuggested(kRepoSuggested),
  legalSuggested(kLegalSuggested),
  stage3contract(kIsStage3contract),
  lastCurrentMonthUnpaid(kIsLastCurrentMonthUnpaid);

  const FilterEnum(this.name);

  final String name;
}
