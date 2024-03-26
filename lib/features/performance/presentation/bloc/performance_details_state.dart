import "package:dls/widgets/sticky_table/header_row.dart";
import "package:equatable/equatable.dart";

import "../../../collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "../../domain/entities/performance_entity.dart";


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
  final List<PerformanceMetricEntity>? data;
  final List<HeaderRow>? headerRows;

  const PerformanceDetailsState(
      {this.status = PerformanceDetailsStatus.none,
        this.errorMessage = "",
        this.data,
        this.headerRows
      });

  PerformanceDetailsState copyWith({
    String? errorMessage,
    PerformanceDetailsStatus? status,
    List<PerformanceMetricEntity>? data,
    List<HeaderRow>? headerRows
  }) {
    return PerformanceDetailsState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        data: data ?? this.data,
        headerRows: headerRows ?? this.headerRows
    );
  }

  @override
  List<Object?> get props => <Object?>[
    status,
    errorMessage,
    data,
    headerRows
  ];
}
