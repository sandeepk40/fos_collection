import "dart:ffi";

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
    this.placeOfDeposit,
    this.branch,
    this.reason,
  });

  final String payInSlipNo;
  final String status;
  final ViewPayInSlipType statusType;
  final Color statusColor;
  final double? totalAmount;
  final String? pisCreationDate;
  final String? placeOfDeposit;
  final String? branch;
  final String? reason;
  @override
  // TODO: implement props
  List<Object?> get props => [
        payInSlipNo,
        status,
        totalAmount,
        pisCreationDate,
        placeOfDeposit,
        branch,
        reason,
      ];
}
