// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_history_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LegalHistoryResponseModel _$LegalHistoryResponseModelFromJson(
        Map<String, dynamic> json) =>
    LegalHistoryResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : LegalHistoryData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LegalHistoryResponseModelToJson(
        LegalHistoryResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

LegalHistoryData _$LegalHistoryDataFromJson(Map<String, dynamic> json) =>
    LegalHistoryData(
      errorCode: json['error_code'] as String? ?? '',
      errorMsg: json['error_msg'] as String? ?? '',
      result: json['result'] == null
          ? null
          : LegalHistoryResult.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LegalHistoryDataToJson(LegalHistoryData instance) =>
    <String, dynamic>{
      'error_code': instance.errorCode,
      'error_msg': instance.errorMsg,
      'result': instance.result,
    };

LegalHistoryResult _$LegalHistoryResultFromJson(Map<String, dynamic> json) =>
    LegalHistoryResult(
      result: (json['result'] as List<dynamic>?)
              ?.map((e) => Result.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      id: json['id'] as int? ?? 0,
      exception: json['exception'] as String? ?? '',
      status: json['status'] as int? ?? 0,
      creationOptions: json['creationOptions'] as int? ?? 0,
      asyncState: json['asyncState'] as String? ?? '',
      completed: json['completed'] as bool? ?? false,
      canceled: json['canceled'] as bool? ?? false,
      faulted: json['faulted'] as bool? ?? false,
      completedSuccessfully: json['completedSuccessfully'] as bool? ?? false,
    );

Map<String, dynamic> _$LegalHistoryResultToJson(LegalHistoryResult instance) =>
    <String, dynamic>{
      'result': instance.result,
      'id': instance.id,
      'exception': instance.exception,
      'status': instance.status,
      'creationOptions': instance.creationOptions,
      'asyncState': instance.asyncState,
      'completed': instance.completed,
      'canceled': instance.canceled,
      'faulted': instance.faulted,
      'completedSuccessfully': instance.completedSuccessfully,
    };

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
      containerKey: json['container_key'] as String? ?? '',
      fileName: json['file_name'] as String? ?? '',
      fileData: json['file_data'] as String? ?? '',
      metaTags: json['metatags'] == null
          ? null
          : MetaTags.fromJson(json['metatags'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'container_key': instance.containerKey,
      'file_name': instance.fileName,
      'file_data': instance.fileData,
      'metatags': instance.metaTags,
    };

MetaTags _$MetaTagsFromJson(Map<String, dynamic> json) => MetaTags(
      absDocId: json['abs_doc_id'] as String? ?? '',
      active: json['active'] as String? ?? '',
      docCntrlNo: json['doc_cntrl_no'] as String? ?? '',
      docSubType: json['doc_sub_type'] as String? ?? '',
      docType: json['doc_type'] as String? ?? '',
      process: json['process'] as String? ?? '',
      product: json['product'] as String? ?? '',
      yyyymm: json['yyyymm'] as String? ?? '',
    );

Map<String, dynamic> _$MetaTagsToJson(MetaTags instance) => <String, dynamic>{
      'abs_doc_id': instance.absDocId,
      'active': instance.active,
      'doc_cntrl_no': instance.docCntrlNo,
      'doc_sub_type': instance.docSubType,
      'doc_type': instance.docType,
      'process': instance.process,
      'product': instance.product,
      'yyyymm': instance.yyyymm,
    };
