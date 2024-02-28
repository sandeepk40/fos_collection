// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_pay_in_slip_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePayInSlipRequestModel _$CreatePayInSlipRequestModelFromJson(
        Map<String, dynamic> json) =>
    CreatePayInSlipRequestModel(
      paymentMode: json['paymentMode'] as String,
      paymentCollections: (json['paymentCollections'] as List<dynamic>)
          .map((e) => PaymentCollections.fromJson(e as Map<String, dynamic>))
          .toList(),
      isCashCollectedOffline: json['isCashCollectedOffline'] as bool?,
    );

Map<String, dynamic> _$CreatePayInSlipRequestModelToJson(
        CreatePayInSlipRequestModel instance) =>
    <String, dynamic>{
      'paymentMode': instance.paymentMode,
      'isCashCollectedOffline': instance.isCashCollectedOffline,
      'paymentCollections':
          instance.paymentCollections.map((e) => e.toJson()).toList(),
    };

PaymentCollections _$PaymentCollectionsFromJson(Map<String, dynamic> json) =>
    PaymentCollections(
      receiptNo: json['receiptNo'] as String,
      receiptDate: json['receiptDate'] as String?,
      receiptAmount: (json['receiptAmount'] as num).toDouble(),
      customerName: json['customerName'] as String?,
      accountType: json['accountType'] as String?,
      branch: json['branch'] as String?,
      hpaNO: json['hpaNO'] as String?,
    );

Map<String, dynamic> _$PaymentCollectionsToJson(PaymentCollections instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'receiptDate': instance.receiptDate,
      'receiptAmount': instance.receiptAmount,
      'customerName': instance.customerName,
      'accountType': instance.accountType,
      'branch': instance.branch,
      'hpaNO': instance.hpaNO,
    };
