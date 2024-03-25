import "package:equatable/equatable.dart";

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
  final List<PerformanceDetailsEntity>? data;

  const PerformanceDetailsState(
      {this.status = PerformanceDetailsStatus.none,
        this.errorMessage = "",
        this.data});

  PerformanceDetailsState copyWith({
    String? errorMessage,
    PerformanceDetailsStatus? status,
    List<PerformanceDetailsEntity>? data
  }) {
    return PerformanceDetailsState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        data: data ?? this.data);
  }

  @override
  List<Object?> get props => <Object?>[
    status,
    errorMessage,
    data
  ];
}
