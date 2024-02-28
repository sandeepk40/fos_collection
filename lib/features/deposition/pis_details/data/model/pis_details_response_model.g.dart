// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pis_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PISDetailsResponseModel _$PISDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    PISDetailsResponseModel(
      status: json['status'] as String? ?? '',
      pisDetailsData: json['data'] == null
          ? null
          : PISData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PISDetailsResponseModelToJson(
        PISDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.pisDetailsData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PISData _$PISDataFromJson(Map<String, dynamic> json) => PISData(
      payInSlipNo: json['payInSlipNo'] as String? ?? '',
      status: json['status'] as String? ?? '',
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0,
      imgSlip: json['imgSlip'] as String? ?? '',
      imgSlipName: json['imgSlipName'] as String? ?? '',
      paymentMode: json['paymentMode'] as String? ?? '',
      pisCreationDate: json['pisCreationDate'] as String? ?? '',
      placeOfDeposit: json['placeOfDeposit'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      receiptDetails: (json['receiptDetails'] as List<dynamic>?)
              ?.map((e) => ReceiptDetails.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      reason: json['reason'] as String? ?? '',
      reasonType: json['reasonType'] as String? ?? '',
      bankDetailsWithAckSlipModel:
          (json['bankDetailsWithAckSlip'] as List<dynamic>?)
                  ?.map((e) => BankDetailWithAckSlipModel.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              [],
      branchName: json['branchName'] as String? ?? '',
      branchCode: json['branchCode'] as String? ?? '',
      isCashCollectedOffline: json['isCashCollectedOffline'] as bool? ?? false,
    );

Map<String, dynamic> _$PISDataToJson(PISData instance) => <String, dynamic>{
      'payInSlipNo': instance.payInSlipNo,
      'status': instance.status,
      'pisCreationDate': instance.pisCreationDate,
      'totalAmount': instance.totalAmount,
      'paymentMode': instance.paymentMode,
      'placeOfDeposit': instance.placeOfDeposit,
      'branch': instance.branch,
      'branchName': instance.branchName,
      'branchCode': instance.branchCode,
      'imgSlip': instance.imgSlip,
      'imgSlipName': instance.imgSlipName,
      'reason': instance.reason,
      'reasonType': instance.reasonType,
      'receiptDetails': instance.receiptDetails,
      'bankDetailsWithAckSlip': instance.bankDetailsWithAckSlipModel,
      'isCashCollectedOffline': instance.isCashCollectedOffline,
    };

ReceiptDetails _$ReceiptDetailsFromJson(Map<String, dynamic> json) =>
    ReceiptDetails(
      hpaNo: json['hpaNo'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      receiptDate: json['receiptDate'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble() ?? 0,
      receiptNo: json['receiptNo'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$ReceiptDetailsToJson(ReceiptDetails instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'hpaNo': instance.hpaNo,
      'receiptAmount': instance.receiptAmount,
      'receiptDate': instance.receiptDate,
      'accountType': instance.accountType,
      'customerName': instance.customerName,
      'branch': instance.branch,
      'status': instance.status,
    };

BankDetailWithAckSlipModel _$BankDetailWithAckSlipModelFromJson(
        Map<String, dynamic> json) =>
    BankDetailWithAckSlipModel(
      bankName: json['bankName'] as String? ?? '',
      bankCode: json['bankCode'] as String? ?? '',
      tcCode: json['tcCode'] as String? ?? '',
      acknowledgementSlip: json['acknowledgementSlip'] as String? ?? '',
      acknowledgementSlipName: json['acknowledgementSlipName'] as String? ?? '',
    );

Map<String, dynamic> _$BankDetailWithAckSlipModelToJson(
        BankDetailWithAckSlipModel instance) =>
    <String, dynamic>{
      'bankName': instance.bankName,
      'bankCode': instance.bankCode,
      'tcCode': instance.tcCode,
      'acknowledgementSlip': instance.acknowledgementSlip,
      'acknowledgementSlipName': instance.acknowledgementSlipName,
    };
