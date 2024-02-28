// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_branch_deposition_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankBranchDepositionRequestModel _$BankBranchDepositionRequestModelFromJson(
        Map<String, dynamic> json) =>
    BankBranchDepositionRequestModel(
      pisNumber: json['pisNumber'] as String?,
      pisAmount: (json['pisAmount'] as num?)?.toDouble(),
      totalNoOfReceipts: json['totalNoOfReceipts'] as int?,
      paymentMode: json['paymentMode'] as String?,
      placeOfDeposit: json['placeOfDeposit'] as String?,
      branchName: json['branchName'] as String?,
      branchCode: json['branchCode'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      custName: json['custName'] as String?,
      receiptDetails: (json['receiptDetails'] as List<dynamic>?)
          ?.map((e) =>
              ReceiptDetailsRequestModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      bankDetailsWithAckSlip: (json['bankDetailsWithAckSlip'] as List<dynamic>?)
          ?.map((e) =>
              BankDetailsWithAckSlipModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      reason: json['reason'] as String?,
      reasonType: json['reasonType'] as String?,
      isRectify: json['isRectify'] as bool?,
      cancelPisNumbers: (json['cancelPisNumbers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      execBranchCode: json['execBranchCode'] as String?,
    );

Map<String, dynamic> _$BankBranchDepositionRequestModelToJson(
        BankBranchDepositionRequestModel instance) =>
    <String, dynamic>{
      'pisNumber': instance.pisNumber,
      'pisAmount': instance.pisAmount,
      'totalNoOfReceipts': instance.totalNoOfReceipts,
      'paymentMode': instance.paymentMode,
      'placeOfDeposit': instance.placeOfDeposit,
      'branchName': instance.branchName,
      'branchCode': instance.branchCode,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'custName': instance.custName,
      'reason': instance.reason,
      'reasonType': instance.reasonType,
      'isRectify': instance.isRectify,
      'cancelPisNumbers': instance.cancelPisNumbers,
      'receiptDetails':
          instance.receiptDetails?.map((e) => e.toJson()).toList(),
      'bankDetailsWithAckSlip':
          instance.bankDetailsWithAckSlip?.map((e) => e.toJson()).toList(),
      'execBranchCode': instance.execBranchCode,
    };

ReceiptDetailsRequestModel _$ReceiptDetailsRequestModelFromJson(
        Map<String, dynamic> json) =>
    ReceiptDetailsRequestModel(
      receiptNo: json['receiptNo'] as String?,
      hpaNo: json['hpaNo'] as String?,
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble(),
      receiptDate: json['receiptDate'] as String?,
      customerName: json['customerName'] as String?,
      branch: json['branch'] as String?,
      accountType: json['accountType'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$ReceiptDetailsRequestModelToJson(
        ReceiptDetailsRequestModel instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'hpaNo': instance.hpaNo,
      'receiptAmount': instance.receiptAmount,
      'receiptDate': instance.receiptDate,
      'customerName': instance.customerName,
      'branch': instance.branch,
      'accountType': instance.accountType,
      'status': instance.status,
    };

BankDetailsWithAckSlipModel _$BankDetailsWithAckSlipModelFromJson(
        Map<String, dynamic> json) =>
    BankDetailsWithAckSlipModel(
      branchName: json['branchName'] as String?,
      bankCode: json['bankCode'] as int?,
      tcCode: json['tcCode'] as String?,
      acknowledgementSlip: json['acknowledgementSlip'] as String?,
      acknowledgementSlipName: json['acknowledgementSlipName'] as String?,
    );

Map<String, dynamic> _$BankDetailsWithAckSlipModelToJson(
        BankDetailsWithAckSlipModel instance) =>
    <String, dynamic>{
      'branchName': instance.branchName,
      'bankCode': instance.bankCode,
      'tcCode': instance.tcCode,
      'acknowledgementSlip': instance.acknowledgementSlip,
      'acknowledgementSlipName': instance.acknowledgementSlipName,
    };
