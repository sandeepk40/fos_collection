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
      contactNumberList:
          (json['primaryBorrowerContactNumberList'] as List<dynamic>?)
                  ?.map((e) => PrimaryBorrowerContactNumberList.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              [],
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
      'primaryBorrowerContactNumberList': instance.contactNumberList,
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

PrimaryBorrowerContactNumberList _$PrimaryBorrowerContactNumberListFromJson(
        Map<String, dynamic> json) =>
    PrimaryBorrowerContactNumberList(
      primaryBorrowerContactNumberId:
          json['primaryBorrowerContactNumberId'] as int? ?? 0,
      primaryBorrowerContactNumberType:
          json['primaryBorrowerContactNumberType'] as String? ?? '',
      contactNumber: json['contactNumber'] as String? ?? '',
      isMobileNo: json['isMobileNo'] as bool? ?? false,
      isMainContact: json['isMainContact'] as bool? ?? false,
      isInvalidContactNumber: json['invalidContactNumber'] as bool? ?? false,
    );

Map<String, dynamic> _$PrimaryBorrowerContactNumberListToJson(
        PrimaryBorrowerContactNumberList instance) =>
    <String, dynamic>{
      'primaryBorrowerContactNumberId': instance.primaryBorrowerContactNumberId,
      'primaryBorrowerContactNumberType':
          instance.primaryBorrowerContactNumberType,
      'contactNumber': instance.contactNumber,
      'isMobileNo': instance.isMobileNo,
      'isMainContact': instance.isMainContact,
      'invalidContactNumber': instance.isInvalidContactNumber,
    };
