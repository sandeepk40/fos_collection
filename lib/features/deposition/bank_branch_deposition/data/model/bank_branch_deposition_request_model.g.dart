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
      bankAccount: json['bankAccount'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      custName: json['custName'] as String?,
      receiptDetails: (json['receiptDetails'] as List<dynamic>?)
          ?.map((e) =>
              ReceiptDetailsRequestModel.fromJson(e as Map<String, dynamic>))
          .toList(),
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
      'bankAccount': instance.bankAccount,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'custName': instance.custName,
      'receiptDetails': instance.receiptDetails,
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
    };
