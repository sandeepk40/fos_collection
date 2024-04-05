import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";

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

  MyTeamsState({
    this.status = MyTeamsStatus.none,
    this.errorMessage = "",
    MyTeamsData? teamsData,
  }) : data = teamsData ?? MyTeamsData();

  MyTeamsState copyWith({
    String? errorMessage,
    MyTeamsStatus? status,
    MyTeamsData? teamsData,
  }) {
    return MyTeamsState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        teamsData: teamsData ?? data);
  }

  @override
  List<Object?> get props =>
      <Object?>[status, errorMessage, data];
}
