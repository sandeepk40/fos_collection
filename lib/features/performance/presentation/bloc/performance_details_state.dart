import "package:equatable/equatable.dart";

import "../../../collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "../../../common/master_config.dart";
import "../../../my_calendar/domain/entities/reportee_entity.dart";

enum PerformanceDetailsStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class PerformanceDetailsState extends Equatable {
  final PerformanceDetailsStatus status;
  final String errorMessage;
  final Map<ReporteeEntity, List<PerformanceMetricEntity>> bodyData;
  final List<DashboardDataValueEntity>? headerRows;
  final int totalCount;

  const PerformanceDetailsState(
      {this.status = PerformanceDetailsStatus.none,
        this.errorMessage = "",
        required this.bodyData,
        this.headerRows,
        this.totalCount = 0,
      });

  PerformanceDetailsState copyWith({
    String? errorMessage,
    PerformanceDetailsStatus? status,
    Map<ReporteeEntity, List<PerformanceMetricEntity>>? data,
    List<DashboardDataValueEntity>? headerRows,
    int? totalCount
  }) {
    return PerformanceDetailsState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        bodyData: data ?? bodyData,
        headerRows: headerRows ?? this.headerRows,
        totalCount: totalCount ?? this.totalCount
    );
  }

  @override
  List<Object?> get props => <Object?>[
    status,
    errorMessage,
    bodyData,
    headerRows,
    totalCount
  ];
}
