import "package:equatable/equatable.dart";

import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";

sealed class MyTeamsEvent extends Equatable {
  const MyTeamsEvent();

  @override
  List<Object> get props => [];
}

final class MyTeamsInitialEvent extends MyTeamsEvent {
  const MyTeamsInitialEvent();
}

final class MyTeamsTypeChange extends MyTeamsEvent {
  final CollectionSummaryType selectedType;

  const MyTeamsTypeChange({required this.selectedType});

  @override
  List<Object> get props => [selectedType];
}

final class MyTeamsRefreshData extends MyTeamsEvent {
  const MyTeamsRefreshData();
}
