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
      totalNoOfAccounts: (json['totalNoOfAccounts'] as num?)?.toInt() ?? 0,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      linkedLoans: (json['linkedLoanDetails'] as List<dynamic>?)
              ?.map((e) =>
                  LinkedLoanItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      contactNumberList:
          (json['primaryBorrowerContactNumberList'] as List<dynamic>?)
                  ?.map((e) => PrimaryBorrowerContactNumberList.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              [],
      contactAddressList: (json['contactAddress'] as List<dynamic>?)
              ?.map((e) =>
                  ContactAddressModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$LinkedLoanDataModelToJson(
        LinkedLoanDataModel instance) =>
    <String, dynamic>{
      'customerName': instance.customerName,
      'totalNoOfAccounts': instance.totalNoOfAccounts,
      'totalCount': instance.totalCount,
      'linkedLoanDetails': instance.linkedLoans,
      'primaryBorrowerContactNumberList': instance.contactNumberList,
      'contactAddress': instance.contactAddressList,
    };

LinkedLoanItemModel _$LinkedLoanItemModelFromJson(Map<String, dynamic> json) =>
    LinkedLoanItemModel(
      contractStatus: json['contractStatus'] as String? ?? '',
      updatesCount: (json['updatesCount'] as num?)?.toInt() ?? 0,
      lineOfBusiness: json['lineOfBusiness'] as String? ?? '',
      hpaNo: json['hpaNo'] as String? ?? '',
      executiveName: json['executiveName'] as String? ?? '',
      allocationUser: json['allocationUser'] as String? ?? '',
      executiveContactNumber: json['executiveContactNumber'] as String? ?? '',
      dispositionAlert: json['dispositionAlerts'] == null
          ? null
          : DispositionAlertModel.fromJson(
              json['dispositionAlerts'] as Map<String, dynamic>),
      nonDispositionAlert: json['nonDispositionAlerts'] == null
          ? null
          : NonDispositionAlertModel.fromJson(
              json['nonDispositionAlerts'] as Map<String, dynamic>),
      allocatedUser: json['isAllocatedUser'] as bool? ?? false,
      isAllocatedToMyReportee:
          json['isAllocatedToMyReportee'] as bool? ?? false,
      firstName: json['firstName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      fatherName: json['fatherName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      overdueDemand: (json['overdueDemand'] as num?)?.toDouble() ?? 0.0,
      currentDemand: (json['currentDemand'] as num?)?.toDouble() ?? 0.0,
      currentAgeing: (json['currentAgeing'] as num?)?.toInt() ?? 0,
      openingAgeing: (json['openingAgeing'] as num?)?.toInt() ?? 0,
      currentDPD: json['currentDPD'] as String? ?? '',
      openingDPD: json['openingDPD'] as String? ?? '',
      badDebtDate: json['badDebtDate'] as String? ?? '',
      disposalLossAmount:
          (json['disposalLossAmount'] as num?)?.toDouble() ?? 0.0,
      disposalLossDate: json['disposalLossDate'] as String? ?? '',
      entityName: json['entityName'] as String? ?? '',
      dueDate: json['dueDate'] as String? ?? '',
      aic: (json['aic'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$LinkedLoanItemModelToJson(
        LinkedLoanItemModel instance) =>
    <String, dynamic>{
      'contractStatus': instance.contractStatus,
      'updatesCount': instance.updatesCount,
      'lineOfBusiness': instance.lineOfBusiness,
      'hpaNo': instance.hpaNo,
      'executiveName': instance.executiveName,
      'allocationUser': instance.allocationUser,
      'executiveContactNumber': instance.executiveContactNumber,
      'dispositionAlerts': instance.dispositionAlert,
      'nonDispositionAlerts': instance.nonDispositionAlert,
      'isAllocatedUser': instance.allocatedUser,
      'isAllocatedToMyReportee': instance.isAllocatedToMyReportee,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'fatherName': instance.fatherName,
      'lastName': instance.lastName,
      'overdueDemand': instance.overdueDemand,
      'openingDPD': instance.openingDPD,
      'currentDPD': instance.currentDPD,
      'currentDemand': instance.currentDemand,
      'openingAgeing': instance.openingAgeing,
      'currentAgeing': instance.currentAgeing,
      'entityName': instance.entityName,
      'disposalLossAmount': instance.disposalLossAmount,
      'disposalLossDate': instance.disposalLossDate,
      'badDebtDate': instance.badDebtDate,
      'dueDate': instance.dueDate,
      'aic': instance.aic,
    };

DispositionAlertModel _$DispositionAlertModelFromJson(
        Map<String, dynamic> json) =>
    DispositionAlertModel(
      disposition: json['disposition'] as String? ?? '',
      subDisposition: json['subDisposition'] as String? ?? '',
      actionCode: json['actionCode'] as String? ?? '',
      dispositionAlertDate: json['dispositionAlertDate'] as String? ?? '',
    );

Map<String, dynamic> _$DispositionAlertModelToJson(
        DispositionAlertModel instance) =>
    <String, dynamic>{
      'disposition': instance.disposition,
      'subDisposition': instance.subDisposition,
      'actionCode': instance.actionCode,
      'dispositionAlertDate': instance.dispositionAlertDate,
    };

NonDispositionAlertModel _$NonDispositionAlertModelFromJson(
        Map<String, dynamic> json) =>
    NonDispositionAlertModel(
      legalInitiated: json['legalInitiated'] as bool? ?? false,
      legalInitiatedDate: json['legalInitiatedDate'] as String? ?? '',
      paymentAmount: (json['paymentAmount'] as num?)?.toDouble() ?? 0.0,
      paymentDate: json['paymentDate'] as String? ?? '',
      repossessionDate: json['repossessionDate'] as String? ?? '',
      repossessionStatus: json['repossessionStatus'] as String? ?? '',
    );

Map<String, dynamic> _$NonDispositionAlertModelToJson(
        NonDispositionAlertModel instance) =>
    <String, dynamic>{
      'legalInitiated': instance.legalInitiated,
      'legalInitiatedDate': instance.legalInitiatedDate,
      'paymentAmount': instance.paymentAmount,
      'paymentDate': instance.paymentDate,
      'repossessionDate': instance.repossessionDate,
      'repossessionStatus': instance.repossessionStatus,
    };

PrimaryBorrowerContactNumberList _$PrimaryBorrowerContactNumberListFromJson(
        Map<String, dynamic> json) =>
    PrimaryBorrowerContactNumberList(
      primaryBorrowerContactNumberId:
          (json['primaryBorrowerContactNumberId'] as num?)?.toInt() ?? 0,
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

ContactAddressModel _$ContactAddressModelFromJson(Map<String, dynamic> json) =>
    ContactAddressModel(
      primaryBorrowerAddressId:
          (json['primaryBorrowerAddressId'] as num?)?.toInt() ?? 0,
      primaryBorrowerAddressType:
          json['primaryBorrowerAddressType'] as String? ?? '',
      addressLine1: json['addressLine1'] as String? ?? '',
      addressLine2: json['addressLine2'] as String? ?? '',
      addressLine3: json['addressLine3'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      createdDt: json['createdDt'] as String? ?? '',
      updatedDt: json['updatedDt'] as String? ?? '',
      mainContact: json['mainContact'] as bool? ?? false,
      invalidAddress: json['invalidAddress'] as bool? ?? false,
    );

Map<String, dynamic> _$ContactAddressModelToJson(
        ContactAddressModel instance) =>
    <String, dynamic>{
      'primaryBorrowerAddressId': instance.primaryBorrowerAddressId,
      'primaryBorrowerAddressType': instance.primaryBorrowerAddressType,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'city': instance.city,
      'state': instance.state,
      'createdDt': instance.createdDt,
      'updatedDt': instance.updatedDt,
      'mainContact': instance.mainContact,
      'invalidAddress': instance.invalidAddress,
    };
