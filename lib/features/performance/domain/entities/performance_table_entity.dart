import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";

class PerformanceTableEntity {
  late List<HeaderRow> headerRows;
  late Map<StickyColumn,List<StickyRow>> performanceMatrix;

  PerformanceTableEntity({
    required Map<StickyColumn,List<StickyRow>>? performanceMatrix,
    required List<HeaderRow> headerRows
  }) {
    this.performanceMatrix = performanceMatrix ?? {};
    this.headerRows = headerRows ?? [];
  }
}