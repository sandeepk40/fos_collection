// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'linked_loan_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LinkedLoanResponseModel _$LinkedLoanResponseModelFromJson(
        Map<String, dynamic> json) =>
    LinkedLoanResponseModel(
      status: json['status'] as String? ?? '',
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    )..data = json['data'] == null
        ? null
        : LinkedLoanDataModel.fromJson(json['data'] as Map<String, dynamic>);

Map<String, dynamic> _$LinkedLoanResponseModelToJson(
        LinkedLoanResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

LinkedLoanDataModel _$LinkedLoanDataModelFromJson(Map<String, dynamic> json) =>
    LinkedLoanDataModel(
      customerName: json['customerName'] as String? ?? '',
      totalNoOfAccounts: json['totalNoOfAccounts'] as int? ?? 0,
    )..linkedLoans = (json['linkedLoanDetails'] as List<dynamic>?)
            ?.map(
                (e) => LinkedLoanItemModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];

Map<String, dynamic> _$LinkedLoanDataModelToJson(
        LinkedLoanDataModel instance) =>
    <String, dynamic>{
      'customerName': instance.customerName,
      'totalNoOfAccounts': instance.totalNoOfAccounts,
      'linkedLoanDetails': instance.linkedLoans,
    };

LinkedLoanItemModel _$LinkedLoanItemModelFromJson(Map<String, dynamic> json) =>
    LinkedLoanItemModel(
      contractStatus: json['contractStatus'] as String? ?? '',
      updatesCount: json['updatesCount'] as int? ?? 0,
      lineOfBusiness: json['lineOfBusiness'] as String? ?? '',
      hpaNo: json['hpaNo'] as String? ?? '',
      executiveFirstName: json['executiveFirstName'] as String? ?? '',
      executiveLastName: json['executiveLastName'] as String? ?? '',
      allocationUser: json['allocationUser'] as String? ?? '',
      executiveContactNumber: json['executiveContactNumber'] as String? ?? '',
      dispositionAlert: json['dispositionAlert'] as String? ?? '',
      dispositionAlertDate: json['dispositionAlertDate'] as String? ?? '',
    );

Map<String, dynamic> _$LinkedLoanItemModelToJson(
        LinkedLoanItemModel instance) =>
    <String, dynamic>{
      'contractStatus': instance.contractStatus,
      'updatesCount': instance.updatesCount,
      'lineOfBusiness': instance.lineOfBusiness,
      'hpaNo': instance.hpaNo,
      'executiveFirstName': instance.executiveFirstName,
      'executiveLastName': instance.executiveLastName,
      'allocationUser': instance.allocationUser,
      'executiveContactNumber': instance.executiveContactNumber,
      'dispositionAlert': instance.dispositionAlert,
      'dispositionAlertDate': instance.dispositionAlertDate,
    };
