// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sme_account_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SmeAccountDetailsResponseModel _$SmeAccountDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    SmeAccountDetailsResponseModel(
      status: json['status'] as String? ?? '',
      accountData: json['data'] == null
          ? null
          : AccountData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SmeAccountDetailsResponseModelToJson(
        SmeAccountDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.accountData,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

AccountData _$AccountDataFromJson(Map<String, dynamic> json) => AccountData(
      smeAccountDetails: json['smeAccountDetails'] == null
          ? null
          : SmeAccountDetails.fromJson(
              json['smeAccountDetails'] as Map<String, dynamic>),
      smeCustomerDetails: json['smeCustomerDetails'] == null
          ? null
          : SmeCustomerDetails.fromJson(
              json['smeCustomerDetails'] as Map<String, dynamic>),
      smeLoanPerformance: json['smeLoanDetails'] == null
          ? null
          : SmeLoanPerformance.fromJson(
              json['smeLoanDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountDataToJson(AccountData instance) =>
    <String, dynamic>{
      'smeAccountDetails': instance.smeAccountDetails,
      'smeCustomerDetails': instance.smeCustomerDetails,
      'smeLoanDetails': instance.smeLoanPerformance,
    };

SmeAccountDetails _$SmeAccountDetailsFromJson(Map<String, dynamic> json) =>
    SmeAccountDetails(
      smeAccountId: (json['smeAccountId'] as num?)?.toInt(),
      allocatedUser: json['allocatedUser'] as String? ?? '',
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      clusterIdHostCif: json['clusterIdHostCif'] as String? ?? '',
      borrowerConstitution: json['borrowerConstitution'] as String? ?? '',
      borrowerEntityName: json['borrowerEntityName'] as String? ?? '',
      lineOfBusiness: json['lineOfBusiness'] as String? ?? '',
      contractType: json['contractType'] as String? ?? '',
      loanDate: json['loanDate'] as String? ?? '',
      loanAmount: (json['loanAmount'] as num?)?.toInt(),
      numberOfInstallments: json['numberOfInstallments'] as String? ?? '0',
      frequency: json['frequency'] as String? ?? '0',
      installmentAmount: (json['installmentAmount'] as num?)?.toInt(),
      nextInstallmentAmount: (json['nextInstallmentAmount'] as num?)?.toInt(),
      nextInstallmentDate: json['nextInstallmentDate'] as String? ?? '',
      borrowerClusterId: json['borrowerClusterId'] as String? ?? '',
      aumAssetUnderManagement: json['aumAssetUnderManagement'] as String? ?? '',
      contractStatus: json['contractStatus'] as String? ?? '',
      peakAgeing: json['peakAgeing'] as String? ?? '0',
      dueDay: json['dueDay'] as String? ?? '',
      npaCategory: json['npaCategory'] as String? ?? '',
      totalOverdueAmount: json['totalOverdueAmount'] as String? ?? '0',
      dueDate: json['dueDate'] as String? ?? '',
      borrowerMobileNumber: json['borrowerMobileNumber'] as String? ?? '',
      overdueDemand: json['overdueDemand'] as String? ?? '0',
      currentDemand: json['currentDemand'] as String? ?? '0',
      openingDpd: (json['openingDpd'] as num?)?.toInt(),
      currentDpd: (json['currentDpd'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SmeAccountDetailsToJson(SmeAccountDetails instance) =>
    <String, dynamic>{
      'smeAccountId': instance.smeAccountId,
      'allocatedUser': instance.allocatedUser,
      'loanAccountNumber': instance.loanAccountNumber,
      'clusterIdHostCif': instance.clusterIdHostCif,
      'borrowerConstitution': instance.borrowerConstitution,
      'borrowerEntityName': instance.borrowerEntityName,
      'lineOfBusiness': instance.lineOfBusiness,
      'contractType': instance.contractType,
      'loanDate': instance.loanDate,
      'loanAmount': instance.loanAmount,
      'numberOfInstallments': instance.numberOfInstallments,
      'frequency': instance.frequency,
      'installmentAmount': instance.installmentAmount,
      'nextInstallmentAmount': instance.nextInstallmentAmount,
      'nextInstallmentDate': instance.nextInstallmentDate,
      'borrowerClusterId': instance.borrowerClusterId,
      'aumAssetUnderManagement': instance.aumAssetUnderManagement,
      'contractStatus': instance.contractStatus,
      'peakAgeing': instance.peakAgeing,
      'dueDay': instance.dueDay,
      'npaCategory': instance.npaCategory,
      'totalOverdueAmount': instance.totalOverdueAmount,
      'dueDate': instance.dueDate,
      'borrowerMobileNumber': instance.borrowerMobileNumber,
      'overdueDemand': instance.overdueDemand,
      'currentDemand': instance.currentDemand,
      'openingDpd': instance.openingDpd,
      'currentDpd': instance.currentDpd,
    };

SmeCustomerDetails _$SmeCustomerDetailsFromJson(Map<String, dynamic> json) =>
    SmeCustomerDetails(
      customerId: (json['customerId'] as num?)?.toInt(),
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      borrowName: json['borrowName'] as String? ?? '',
      borrowFathersName: json['borrowFathersName'] as String? ?? '',
      borrowerAddress: json['borrowerAddress'] as String? ?? '',
      borrowCustomerSegmentation:
          json['borrowCustomerSegmentation'] as String? ?? '',
      borrowCustomerSubSegmentation:
          json['borrowCustomerSubSegmentation'] as String? ?? '',
      borrowRegisteredAddress: json['borrowRegisteredAddress'] as String? ?? '',
      borrowBusinessAddress: json['borrowBusinessAddress'] as String? ?? '',
      borrowOfficeNumber: json['borrowOfficeNumber'] as String? ?? '',
      borrowRepresentativeName:
          json['borrowRepresentativeName'] as String? ?? '',
      borrowRepresentativeDesignation:
          json['borrowRepresentativeDesignation'] as String? ?? '',
      borrowRepresentativeEmailId:
          json['borrowRepresentativeEmailId'] as String? ?? '',
      coBorrowerMobileNumber: json['coBorrowerMobileNumber'] as String? ?? '',
      coBorrowPermanentAddress:
          json['coBorrowPermanentAddress'] as String? ?? '',
      coBorrowCurrentAddress: json['coBorrowCurrentAddress'] as String? ?? '',
      guarantorCurrentAddress: json['guarantorCurrentAddress'] as String? ?? '',
      guarantorPermanentAddress:
          json['guarantorPermanentAddress'] as String? ?? '',
      borrowNonIndClusterId: json['borrowNonIndClusterId'] as String? ?? '',
      coBorrowName: json['coBorrowName'] as String? ?? '',
      guarantorBorrowName: json['guarantorBorrowName'] as String? ?? '',
      guarantorMobileNumber: json['guarantorMobileNumber'] as String? ?? '',
    );

Map<String, dynamic> _$SmeCustomerDetailsToJson(SmeCustomerDetails instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'loanAccountNumber': instance.loanAccountNumber,
      'customerName': instance.customerName,
      'borrowName': instance.borrowName,
      'borrowFathersName': instance.borrowFathersName,
      'borrowerAddress': instance.borrowerAddress,
      'borrowCustomerSegmentation': instance.borrowCustomerSegmentation,
      'borrowCustomerSubSegmentation': instance.borrowCustomerSubSegmentation,
      'borrowRegisteredAddress': instance.borrowRegisteredAddress,
      'borrowBusinessAddress': instance.borrowBusinessAddress,
      'borrowOfficeNumber': instance.borrowOfficeNumber,
      'borrowRepresentativeName': instance.borrowRepresentativeName,
      'borrowRepresentativeDesignation':
          instance.borrowRepresentativeDesignation,
      'borrowRepresentativeEmailId': instance.borrowRepresentativeEmailId,
      'coBorrowerMobileNumber': instance.coBorrowerMobileNumber,
      'coBorrowPermanentAddress': instance.coBorrowPermanentAddress,
      'coBorrowCurrentAddress': instance.coBorrowCurrentAddress,
      'guarantorCurrentAddress': instance.guarantorCurrentAddress,
      'guarantorPermanentAddress': instance.guarantorPermanentAddress,
      'borrowNonIndClusterId': instance.borrowNonIndClusterId,
      'coBorrowName': instance.coBorrowName,
      'guarantorBorrowName': instance.guarantorBorrowName,
      'guarantorMobileNumber': instance.guarantorMobileNumber,
    };

SmeLoanPerformance _$SmeLoanPerformanceFromJson(Map<String, dynamic> json) =>
    SmeLoanPerformance(
      performanceId: (json['performanceId'] as num?)?.toInt(),
      amountCollectedTillDate:
          json['amountCollectedTillDate'] as String? ?? '0',
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      noInstallmentPaid: json['noInstallmentPaid'] as String? ?? '0',
      chequeReturnCharges: json['chequeReturnCharges'] as String? ?? '0',
      aic: json['aic'] as String? ?? '0',
      repossessionCharges: json['repossessionCharges'] as String? ?? '0',
      disposalLossDate: json['disposalLossDate'] as String? ?? '',
      delinquencyStringLast6: json['delinquencyStringLast6'] as String? ?? '',
      pkId: json['pkId'] as String? ?? '',
      acctId: json['acctId'] as String? ?? '',
    );

Map<String, dynamic> _$SmeLoanPerformanceToJson(SmeLoanPerformance instance) =>
    <String, dynamic>{
      'performanceId': instance.performanceId,
      'amountCollectedTillDate': instance.amountCollectedTillDate,
      'loanAccountNumber': instance.loanAccountNumber,
      'noInstallmentPaid': instance.noInstallmentPaid,
      'chequeReturnCharges': instance.chequeReturnCharges,
      'aic': instance.aic,
      'repossessionCharges': instance.repossessionCharges,
      'disposalLossDate': instance.disposalLossDate,
      'delinquencyStringLast6': instance.delinquencyStringLast6,
      'pkId': instance.pkId,
      'acctId': instance.acctId,
    };
