// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_bank_accounts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBankAccountsResponseModel _$GetBankAccountsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetBankAccountsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : GetBankAccountsDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetBankAccountsResponseModelToJson(
        GetBankAccountsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

GetBankAccountsDataModel _$GetBankAccountsDataModelFromJson(
        Map<String, dynamic> json) =>
    GetBankAccountsDataModel(
      bankAccounts: (json['bankAccounts'] as List<dynamic>?)
              ?.map((e) =>
                  GetBankAccountsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$GetBankAccountsDataModelToJson(
        GetBankAccountsDataModel instance) =>
    <String, dynamic>{
      'bankAccounts': instance.bankAccounts,
    };

GetBankAccountsData _$GetBankAccountsDataFromJson(Map<String, dynamic> json) =>
    GetBankAccountsData(
      customerType: json['customerType'] as String? ?? '',
      ifscCode: json['ifscCode'] as String? ?? '',
      bankName: json['bankName'] as String? ?? '',
      accountNumber: json['accountNumber'] as String? ?? '',
      accountHolderName: json['accountHolderName'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      isRegistered: json['isRegistered'] as bool? ?? null,
      nachStatus: json['nachStatus'] as String? ?? '',
      nameMatchedPercent: json['nameMatchedPercent'] as String? ?? '',
      bankAccountDetailsId: json['bankAccountDetailsId'] as int? ?? 0,
      updatedAtContract: json['updatedAtContract'] as bool? ?? true,
    );

Map<String, dynamic> _$GetBankAccountsDataToJson(
        GetBankAccountsData instance) =>
    <String, dynamic>{
      'customerType': instance.customerType,
      'ifscCode': instance.ifscCode,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
      'accountHolderName': instance.accountHolderName,
      'accountType': instance.accountType,
      'isRegistered': instance.isRegistered,
      'nachStatus': instance.nachStatus,
      'nameMatchedPercent': instance.nameMatchedPercent,
      'bankAccountDetailsId': instance.bankAccountDetailsId,
      'updatedAtContract': instance.updatedAtContract,
    };
