import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";

@immutable
abstract class MyTeamsEvent extends Equatable {
  const MyTeamsEvent();

  @override
  List<Object> get props => [];
}

class MyTeamsInitialEvent extends MyTeamsEvent {
  const MyTeamsInitialEvent();
}

class MyTeamsTypeChange extends MyTeamsEvent {
  final CollectionSummaryType selectedType;

  const MyTeamsTypeChange({required this.selectedType});

  @override
  List<Object> get props => [selectedType];
}

class MyTeamsRefreshData extends MyTeamsEvent {
  const MyTeamsRefreshData();
}
