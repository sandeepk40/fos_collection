// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rejected_receipts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RejectedReceiptsResponseModel _$RejectedReceiptsResponseModelFromJson(
        Map<String, dynamic> json) =>
    RejectedReceiptsResponseModel(
      status: json['status'] as String? ?? '',
      rejectedReceiptsData: (json['data'] as List<dynamic>?)
          ?.map((e) => RejectedReceiptData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RejectedReceiptsResponseModelToJson(
        RejectedReceiptsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.rejectedReceiptsData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

RejectedReceiptData _$RejectedReceiptDataFromJson(Map<String, dynamic> json) =>
    RejectedReceiptData(
      receiptNo: json['receiptNo'] as String? ?? '',
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble() ?? 0.0,
      receiptDate: json['receiptDate'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      paymentMode: json['paymentMode'] as String? ?? '',
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      payInSlipNo: json['payInSlipNo'] as String? ?? '',
      handOverStatus: json['handOverStatus'] as String? ?? '',
      clusterId: json['clusterId'] as String? ?? '',
      allocationUser: json['allocationUser'] as String? ?? '',
    );

Map<String, dynamic> _$RejectedReceiptDataToJson(
        RejectedReceiptData instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'customerName': instance.customerName,
      'paymentMode': instance.paymentMode,
      'receiptNo': instance.receiptNo,
      'receiptAmount': instance.receiptAmount,
      'allocationUser': instance.allocationUser,
      'clusterId': instance.clusterId,
      'payInSlipNo': instance.payInSlipNo,
      'handOverStatus': instance.handOverStatus,
      'receiptDate': instance.receiptDate,
      'accountType': instance.accountType,
      'branch': instance.branch,
    };
