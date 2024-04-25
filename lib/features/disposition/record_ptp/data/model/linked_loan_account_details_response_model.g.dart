// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'linked_loan_account_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LinkedLoanAccountDetailsResponseModel
    _$LinkedLoanAccountDetailsResponseModelFromJson(
            Map<String, dynamic> json) =>
        LinkedLoanAccountDetailsResponseModel(
          status: json['status'] as String? ?? '',
          data: json['data'] == null
              ? null
              : LinkedLoanAccountDetailsDataResponseModel.fromJson(
                  json['data'] as Map<String, dynamic>),
          errorCode: json['errorCode'] as String? ?? '',
          errorResponse: json['errorResponse'] == null
              ? null
              : ErrorResponse.fromJson(
                  json['errorResponse'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$LinkedLoanAccountDetailsResponseModelToJson(
        LinkedLoanAccountDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data?.toJson(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

LinkedLoanAccountDetailsDataResponseModel
    _$LinkedLoanAccountDetailsDataResponseModelFromJson(
            Map<String, dynamic> json) =>
        LinkedLoanAccountDetailsDataResponseModel(
          linkedLoanCount: json['linkedLoanCount'] as int? ?? 0,
        );

Map<String, dynamic> _$LinkedLoanAccountDetailsDataResponseModelToJson(
        LinkedLoanAccountDetailsDataResponseModel instance) =>
    <String, dynamic>{
      'linkedLoanCount': instance.linkedLoanCount,
    };
