class MyTaskEntity {
  final MyTaskType type;
  final double value;
  final String? unit;

  MyTaskEntity({
    required this.type,
    required this.value,
    this.unit = "",
  });
}

enum MyTaskType {
  casesToday,
  cashTobeDepositied,
  ffContracts,
  is30Plus6MOBContracts,
  lastPlusCurrentMonthUnpaid,
  ageing1FF,
  ageing3FF,
  stage3Contracts,
  is3PlusBrokenPTP,
  ageing2FF,
  unpaidCCcases,
  ageing4to12FF,
  fiAssigned,
  repoStock,
  undefined,
}
