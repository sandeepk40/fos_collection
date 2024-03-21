import "package:equatable/equatable.dart";

class PerformanceDetailsEntity with EquatableMixin {
  final String sapCode;
  final String reporteeName;
  final int contractCount;
  final int collectionEfficiencyPercent;
  final int cdEfficiencyPercent;
  final int fwdFlowPercent;
  final int is30Plus6Mob;
  final int pnpaCount;
  final int nilOdPercent;
  final int earlyDeliqPercent;
  final int ageing0PerfPercent;
  final int npaResolutionPercent;
  final int bdBook;
  final double amountCollected;
  final double incentive;
  final int ageing1FFPercent;
  final int ageing2FFPercent;
  final int ageing3FFPercent;

  PerformanceDetailsEntity({
    required this.sapCode,
    required this.reporteeName,
    required this.contractCount,
    required this.collectionEfficiencyPercent,
    required this.cdEfficiencyPercent,
    required this.fwdFlowPercent,
    required this.is30Plus6Mob,
    required this.pnpaCount,
    required this.nilOdPercent,
    required this.earlyDeliqPercent,
    required this.ageing0PerfPercent,
    required this.npaResolutionPercent,
    required this.bdBook,
    required this.amountCollected,
    required this.incentive,
    required this.ageing1FFPercent,
    required this.ageing2FFPercent,
    required this.ageing3FFPercent,
  });

  @override
  List<Object?> get props => [
        sapCode,
        reporteeName,
        contractCount,
        collectionEfficiencyPercent,
        cdEfficiencyPercent,
        fwdFlowPercent,
        is30Plus6Mob,
        pnpaCount,
        nilOdPercent,
        earlyDeliqPercent,
        ageing0PerfPercent,
        npaResolutionPercent,
        bdBook,
        amountCollected,
        incentive,
        ageing1FFPercent,
        ageing2FFPercent,
        ageing3FFPercent
      ];
}
