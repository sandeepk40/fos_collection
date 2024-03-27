// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerformanceDetailsResponseModel _$PerformanceDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    PerformanceDetailsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : PerformanceData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PerformanceDetailsResponseModelToJson(
        PerformanceDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PerformanceData _$PerformanceDataFromJson(Map<String, dynamic> json) =>
    PerformanceData(
      reporteesPerformanceMatrix: (json['reporteePerformanceData']
              as List<dynamic>?)
          ?.map((e) => PerformanceMetrics.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalContactCount: json['totalContactCount'] as int? ?? 0,
    );

Map<String, dynamic> _$PerformanceDataToJson(PerformanceData instance) =>
    <String, dynamic>{
      'reporteePerformanceData': instance.reporteesPerformanceMatrix,
      'totalContactCount': instance.totalContactCount,
    };

PerformanceMetrics _$PerformanceMetricsFromJson(Map<String, dynamic> json) =>
    PerformanceMetrics(
      sapCode: json['sapCode'] as String? ?? '',
      reporteeName: json['reporteeName'] as String? ?? '',
      collectionEfficiencyPercent:
          json['collectionEfficiencyPercent'] as int? ?? 0,
      cdEfficiencyPercent: json['cdEfficiencyPercent'] as int? ?? 0,
      fwdFlowPercent: json['fwdFlowPercent'] as int? ?? 0,
      is30Plus6Mob: json['is30Plus6Mob'] as int? ?? 0,
      pnpaCount: json['pnpaCount'] as int? ?? 0,
      nilOdPercent: json['nilOdPercent'] as int? ?? 0,
      earlyDeliqPercent: json['earlyDeliqPercent'] as int? ?? 0,
      ageing0PerfPercent: json['ageing0PerfPercent'] as int? ?? 0,
      npaResolutionPercent: json['npaResolutionPercent'] as int? ?? 0,
      bdBook: json['bdBook'] as int? ?? 0,
      amountCollected: (json['amountCollected'] as num?)?.toDouble() ?? 0.0,
      incentive: (json['incentive'] as num?)?.toDouble() ?? 0.0,
      ageing1FFPercent: json['ageing1FFPercent'] as int? ?? 0,
      ageing2FFPercent: json['ageing2FFPercent'] as int? ?? 0,
      ageing3FFPercent: json['ageing3FFPercent'] as int? ?? 0,
    )..contractCount = json['contractCount'] as int? ?? 0;

Map<String, dynamic> _$PerformanceMetricsToJson(PerformanceMetrics instance) =>
    <String, dynamic>{
      'sapCode': instance.sapCode,
      'reporteeName': instance.reporteeName,
      'contractCount': instance.contractCount,
      'collectionEfficiencyPercent': instance.collectionEfficiencyPercent,
      'cdEfficiencyPercent': instance.cdEfficiencyPercent,
      'fwdFlowPercent': instance.fwdFlowPercent,
      'is30Plus6Mob': instance.is30Plus6Mob,
      'pnpaCount': instance.pnpaCount,
      'nilOdPercent': instance.nilOdPercent,
      'earlyDeliqPercent': instance.earlyDeliqPercent,
      'ageing0PerfPercent': instance.ageing0PerfPercent,
      'npaResolutionPercent': instance.npaResolutionPercent,
      'bdBook': instance.bdBook,
      'amountCollected': instance.amountCollected,
      'incentive': instance.incentive,
      'ageing1FFPercent': instance.ageing1FFPercent,
      'ageing2FFPercent': instance.ageing2FFPercent,
      'ageing3FFPercent': instance.ageing3FFPercent,
    };
