import "package:equatable/equatable.dart";
import "../../domain/entities/roll_rate_entity.dart";

enum RollRateStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

abstract class RollRateState extends Equatable {
  const RollRateState();

  @override
  List<Object?> get props => <Object?>[];
}

class RollRateCompletedState extends RollRateState {
  final RollRateStatus status;
  final String errorMessage;
  final String selectedFilter;
  final Map<String, List<RollRateEntity>?>? data;
  final List<RollRateEntity>? filteredData;
  final List<String>? filtersChipList;

  const RollRateCompletedState(
      {this.status = RollRateStatus.none,
      this.errorMessage = "",
      this.selectedFilter = "",
      this.data,
      this.filteredData,
      this.filtersChipList});

  RollRateCompletedState copyWith({
    String? errorMessage,
    String? selectedFilter,
    RollRateStatus? status,
    Map<String, List<RollRateEntity>?>? data,
    List<RollRateEntity>? filteredData,
    List<String>? filtersChipList,
  }) {
    return RollRateCompletedState(
        errorMessage: errorMessage ?? this.errorMessage,
        selectedFilter: selectedFilter ?? this.selectedFilter,
        status: status ?? this.status,
        data: data ?? this.data,
        filteredData: filteredData ?? this.filteredData,
        filtersChipList: filtersChipList ?? this.filtersChipList);
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        errorMessage,
        selectedFilter,
        data,
        filteredData,
        filtersChipList
      ];
}
