import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "../../../../../core/collection_enums.dart";
import "../../../rectify_pis/short_excess_amount/domain/enitities/rectify_pis_entity.dart";
import "../../domain/entities/pis_details_entity.dart";

enum PISDetailsStatus {
  initial,
  success,
  failure,
  rectifyPis,
  viewReceiptPDFSuccess
}

final class PISDetailsState extends Equatable {
  PISDetailsState copyWith({
    Key? key,
    final PISDetailsStatus? pisDetailsState,
    final PISDetailsEntity? pisDetailsEntity,
    final RectifyPisEntity? rectifyPisEntity,
    final String? errorMessage,
    final FileType? docType,
    final String? receiptPDFData,
    final String? fileName,
  }) {
    return PISDetailsState(
        key: key ?? this.key,
        pisDetailsState: pisDetailsState ?? this.pisDetailsState,
        pisDetailsEntity: pisDetailsEntity ?? this.pisDetailsEntity,
        rectifyPisEntity: rectifyPisEntity ?? this.rectifyPisEntity,
        errorMessage: errorMessage ?? this.errorMessage,
        docType: docType ?? this.docType,
        receiptPDFData: receiptPDFData ?? this.receiptPDFData,
        fileName: fileName ?? this.fileName);
  }

  const PISDetailsState({
    this.pisDetailsState = PISDetailsStatus.initial,
    this.key,
    this.errorMessage,
    this.pisDetailsEntity,
    this.rectifyPisEntity,
    this.docType,
    this.receiptPDFData,
    this.fileName,
  });
  final Key? key;
  final PISDetailsStatus? pisDetailsState;
  final PISDetailsEntity? pisDetailsEntity;
  final RectifyPisEntity? rectifyPisEntity;
  final String? errorMessage;
  final FileType? docType;
  final String? receiptPDFData;
  final String? fileName;

  @override
  List<Object?> get props => [
        key,
        pisDetailsState,
        pisDetailsEntity,
        errorMessage,
        rectifyPisEntity,
        docType,
        fileName,
        receiptPDFData
      ];
}
