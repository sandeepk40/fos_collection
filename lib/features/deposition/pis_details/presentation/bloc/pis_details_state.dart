import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "../../domain/entities/pis_details_entity.dart";

enum PISDetailsStatus {
  initial,
  success,
  failure,
}

class PISDetailsState extends Equatable {
  PISDetailsState copyWith({
    Key? key,
    final PISDetailsStatus? pisDetailsState,
    final PISDetailsEntity? pisDetailsEntity,
    final String? errorMessage,
  }) {
    return PISDetailsState(
        key: key ?? this.key,
        pisDetailsState: pisDetailsState ?? this.pisDetailsState,
        pisDetailsEntity: pisDetailsEntity ?? this.pisDetailsEntity,
        errorMessage: errorMessage ?? this.errorMessage);
  }

  const PISDetailsState({
    this.pisDetailsState = PISDetailsStatus.initial,
    this.key,
    this.errorMessage,
    this.pisDetailsEntity,
  });
  final Key? key;
  final PISDetailsStatus? pisDetailsState;
  final PISDetailsEntity? pisDetailsEntity;
  final String? errorMessage;
  @override
  List<Object?> get props =>
      [key, pisDetailsState, pisDetailsEntity, errorMessage];
}
