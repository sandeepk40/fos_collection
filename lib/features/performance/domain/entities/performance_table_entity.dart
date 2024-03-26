import "package:dls/widgets/sticky_table/header_row.dart";

import "../../../collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "performance_entity.dart";

class PerformanceTableEntity {
  late List<PerformanceMetricEntity> performanceMetrics;
  late List<HeaderRow> headerRows;

  PerformanceTableEntity({
    required List<PerformanceMetricEntity>? performanceMetrics,
    required List<HeaderRow> headerRows
  }) {
    this.performanceMetrics = performanceMetrics ?? [];
    this.headerRows = headerRows ?? [];
  }
}