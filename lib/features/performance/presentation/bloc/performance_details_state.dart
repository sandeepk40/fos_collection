import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:equatable/equatable.dart";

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
  final Map<StickyColumn, List<StickyRow>> data;
  final List<HeaderRow>? headerRows;

  const PerformanceDetailsState(
      {this.status = PerformanceDetailsStatus.none,
        this.errorMessage = "",
        required this.data,
        this.headerRows
      });

  PerformanceDetailsState copyWith({
    String? errorMessage,
    PerformanceDetailsStatus? status,
    Map<StickyColumn, List<StickyRow>>? data,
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
