import "../../../collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "../../../common/master_config.dart";
import "../../../my_calendar/domain/entities/reportee_entity.dart";

class PerformanceTableEntity {
  late int totalNoOfContracts;
  late List<DashboardDataValueEntity> headerRows;
  late Map<ReporteeEntity, List<PerformanceMetricEntity>> performanceMatrix;

  PerformanceTableEntity(
      {int? totalNoOfContracts,
      required Map<ReporteeEntity, List<PerformanceMetricEntity>>?
          performanceMatrix,
      required List<DashboardDataValueEntity>? headerRows}) {
    this.performanceMatrix = performanceMatrix ?? {};
    this.headerRows = headerRows ?? [];
    this.totalNoOfContracts = totalNoOfContracts ?? 0;
  }
}
