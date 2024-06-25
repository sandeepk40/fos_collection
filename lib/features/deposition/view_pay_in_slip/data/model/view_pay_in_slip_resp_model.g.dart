// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_pay_in_slip_resp_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ViewPayInSlipRespModel _$ViewPayInSlipRespModelFromJson(
        Map<String, dynamic> json) =>
    ViewPayInSlipRespModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : ViewPayInSlipDataResp.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ViewPayInSlipRespModelToJson(
        ViewPayInSlipRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ViewPayInSlipDataResp _$ViewPayInSlipDataRespFromJson(
        Map<String, dynamic> json) =>
    ViewPayInSlipDataResp(
      viewPayInSlips: (json['payInSlips'] as List<dynamic>?)
              ?.map(
                  (e) => ViewPayInSlipModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$ViewPayInSlipDataRespToJson(
        ViewPayInSlipDataResp instance) =>
    <String, dynamic>{
      'payInSlips': instance.viewPayInSlips,
    };

ViewPayInSlipModel _$ViewPayInSlipModelFromJson(Map<String, dynamic> json) =>
    ViewPayInSlipModel(
      payInSlipNo: json['payInSlipNo'] as String? ?? '',
      status: json['status'] as String? ?? '',
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      pisCreationDate: json['pisCreationDate'] as String? ?? '',
      pisUpdatedDate: json['pisUpdatedDate'] as String? ?? '',
      placeOfDeposit: json['placeOfDeposit'] as String? ?? '',
      branchCode: json['branchCode'] as String? ?? '',
      tcCode: json['tcCode'] as String? ?? '',
      branchName: json['branchName'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
    );

Map<String, dynamic> _$ViewPayInSlipModelToJson(ViewPayInSlipModel instance) =>
    <String, dynamic>{
      'payInSlipNo': instance.payInSlipNo,
      'status': instance.status,
      'totalAmount': instance.totalAmount,
      'pisCreationDate': instance.pisCreationDate,
      'pisUpdatedDate': instance.pisUpdatedDate,
      'placeOfDeposit': instance.placeOfDeposit,
      'branchCode': instance.branchCode,
      'branchName': instance.branchName,
      'tcCode': instance.tcCode,
      'reason': instance.reason,
    };
