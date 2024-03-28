import "package:equatable/equatable.dart";

class PerformanceEntity with EquatableMixin {
  final String sapCode;
  final String reporteeName;
  final int? contractCount;
  final double? collectionEfficiencyPercent;
  final double? cdEfficiencyPercent;
  final double? fwdFlowPercent;
  final double? is30Plus6Mob;
  final int? pnpaCount;
  final double? nilOdPercent;
  final double? earlyDeliqPercent;
  final double? ageing0PerfPercent;
  final double? npaResolutionPercent;
  final int? bdBook;
  final double? amountCollected;
  final double? incentive;
  final double? ageing1FFPercent;
  final double? ageing2FFPercent;
  final double? ageing3FFPercent;

  PerformanceEntity({
    required this.sapCode,
    required this.reporteeName,
    this.contractCount,
    this.collectionEfficiencyPercent,
    this.cdEfficiencyPercent,
    this.fwdFlowPercent,
    this.is30Plus6Mob,
    this.pnpaCount,
    this.nilOdPercent,
    this.earlyDeliqPercent,
    this.ageing0PerfPercent,
    this.npaResolutionPercent,
    this.bdBook,
    this.amountCollected,
    this.incentive,
    this.ageing1FFPercent,
    this.ageing2FFPercent,
    this.ageing3FFPercent,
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
