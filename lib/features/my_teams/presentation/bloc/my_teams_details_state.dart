import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";
import "../../domain/entities/my_teams_data.dart";

enum MyTeamsStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class MyTeamsState extends Equatable {
  final MyTeamsStatus status;
  final String errorMessage;
  final MyTeamsData data;
  final TeamsSummaryData selectedDataItem;
  final CollectionSummaryType selected;

  MyTeamsState({
    this.status = MyTeamsStatus.none,
    this.errorMessage = "",
    this.selected = CollectionSummaryType.undefined,
    MyTeamsData? teamsData,
    TeamsSummaryData? selectedData,
  })  : data = teamsData ?? MyTeamsData(),
        selectedDataItem = selectedData ??
            TeamsSummaryData(
              type: CollectionSummaryType.undefined,
              activities: TeamsMetricsData<CollectionsMetricEntity>(
                totalCount: 0,
                dataEntries: {},
                headerRows: [],
              ),
              collections: TeamsMetricsData<CollectionsMetricEntity>(
                  totalCount: 0, dataEntries: {}, headerRows: []),
            );

  MyTeamsState copyWith({
    String? errorMessage,
    MyTeamsStatus? status,
    MyTeamsData? teamsData,
    TeamsSummaryData? selectedData,
    CollectionSummaryType? newSelected,
  }) {
    return MyTeamsState(
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      teamsData: teamsData ?? data,
      selectedData: selectedData ?? selectedDataItem,
      selected: newSelected ?? selected,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        errorMessage,
        data,
        selected,
        selectedDataItem,
      ];
}
