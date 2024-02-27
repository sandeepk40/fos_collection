// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_bank_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBankDetailsResponseModel _$GetBankDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetBankDetailsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : GetBankDetailsDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetBankDetailsResponseModelToJson(
        GetBankDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

GetBankDetailsDataModel _$GetBankDetailsDataModelFromJson(
        Map<String, dynamic> json) =>
    GetBankDetailsDataModel(
      bankAccounts: (json['bankAccounts'] as List<dynamic>?)
              ?.map(
                  (e) => GetBankDetailsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$GetBankDetailsDataModelToJson(
        GetBankDetailsDataModel instance) =>
    <String, dynamic>{
      'bankAccounts': instance.bankAccounts,
    };

GetBankDetailsData _$GetBankDetailsDataFromJson(Map<String, dynamic> json) =>
    GetBankDetailsData(
      hpaNo: json['hpaNo'] as String? ?? '',
      customerType: json['customerType'] as String? ?? '',
      ifscCode: json['ifscCode'] as String? ?? '',
      bankName: json['bankName'] as String? ?? '',
      accountNumber: json['accountNumber'] as num? ?? 0,
      accountHolderName: json['accountHolderName'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      isRegistered: json['isRegistered'] as bool? ?? false,
      status: json['status'] as String? ?? '',
      isNameMatched: json['isNameMatched'] as bool? ?? false,
    );

Map<String, dynamic> _$GetBankDetailsDataToJson(GetBankDetailsData instance) =>
    <String, dynamic>{
      'hpaNo': instance.hpaNo,
      'customerType': instance.customerType,
      'ifscCode': instance.ifscCode,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
      'accountHolderName': instance.accountHolderName,
      'accountType': instance.accountType,
      'isRegistered': instance.isRegistered,
      'status': instance.status,
      'isNameMatched': instance.isNameMatched,
    };
