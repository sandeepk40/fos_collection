import "package:equatable/equatable.dart";
import "package:flutter/material.dart";

import "../../../../../core/collection_enums.dart";

class ViewPayInSlipDataEntity {
  final List<ViewPayInSlipEntity> viewPayInSlips;

  ViewPayInSlipDataEntity(this.viewPayInSlips);
}

class ViewPayInSlipEntity with EquatableMixin {
  ViewPayInSlipEntity({
    required this.payInSlipNo,
    required this.status,
    required this.statusType,
    required this.statusColor,
    this.totalAmount,
    this.pisCreationDate,
    this.pisUpdatedDate,
    this.placeOfDeposit,
    this.branchCode,
    this.branchName,
    this.tcCode,
    this.reason,
    this.isSelected = false,
  });

  final String payInSlipNo;
  final String status;
  final ViewPayInSlipType statusType;
  final Color statusColor;
  final double? totalAmount;
  final String? pisCreationDate;
  final String? pisUpdatedDate;
  final String? placeOfDeposit;
  final String? branchCode;
  final String? branchName;
  final String? tcCode;
  final String? reason;
  bool isSelected;

  @override
  // TODO: implement props
  List<Object?> get props => [
        payInSlipNo,
        status,
        totalAmount,
        pisCreationDate,
        pisUpdatedDate,
        placeOfDeposit,
        branchCode,
        branchName,
        tcCode,
        reason,
        isSelected,
      ];
}
