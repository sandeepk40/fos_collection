// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_collection_summary_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefreshCollectionsSummaryResponseModel
    _$RefreshCollectionsSummaryResponseModelFromJson(
            Map<String, dynamic> json) =>
        RefreshCollectionsSummaryResponseModel(
          status: json['status'] as String? ?? '',
          errorCode: json['errorCode'] as String? ?? '',
          errorResponse: json['errorMessages'] == null
              ? null
              : ErrorResponse.fromJson(
                  json['errorMessages'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$RefreshCollectionsSummaryResponseModelToJson(
        RefreshCollectionsSummaryResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
