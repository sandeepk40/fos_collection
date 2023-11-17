// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountDetailsResponseModel _$AccountDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    AccountDetailsResponseModel(
      status: json['status'] as String? ?? '',
      accountData: json['data'] == null
          ? null
          : AccountData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountDetailsResponseModelToJson(
        AccountDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.accountData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AccountData _$AccountDataFromJson(Map<String, dynamic> json) => AccountData(
      accountDetails: (json['accountdetails'] as List<dynamic>?)
              ?.map(
                  (e) => AccountDetailsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$AccountDataToJson(AccountData instance) =>
    <String, dynamic>{
      'accountdetails': instance.accountDetails,
    };

AccountDetailsData _$AccountDetailsDataFromJson(Map<String, dynamic> json) =>
    AccountDetailsData(
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      primaryBorrower: json['primaryBorrower'] == null
          ? null
          : PrimaryBorrower.fromJson(
              json['primaryBorrower'] as Map<String, dynamic>),
      coBorrowers: (json['coborrowers'] as List<dynamic>?)
              ?.map((e) => CoBorrowers.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      loanDetails: json['loanDetails'] == null
          ? null
          : LoanDetails.fromJson(json['loanDetails'] as Map<String, dynamic>),
      guarantors: (json['guarantors'] as List<dynamic>?)
              ?.map((e) => Guarantors.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      linkedLoanDetails: (json['linkedLoans'] as List<dynamic>?)
              ?.map(
                  (e) => LinkedLoanDetails.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      bureauHistory: json['bureau'] == null
          ? null
          : BureauHistory.fromJson(json['bureau'] as Map<String, dynamic>),
      vehicleDetails: json['vehicleDetails'] == null
          ? null
          : VehicleDetails.fromJson(
              json['vehicleDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountDetailsDataToJson(AccountDetailsData instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'primaryBorrower': instance.primaryBorrower,
      'coborrowers': instance.coBorrowers,
      'loanDetails': instance.loanDetails,
      'guarantors': instance.guarantors,
      'linkedLoans': instance.linkedLoanDetails,
      'bureau': instance.bureauHistory,
      'vehicleDetails': instance.vehicleDetails,
    };

PrimaryBorrower _$PrimaryBorrowerFromJson(Map<String, dynamic> json) =>
    PrimaryBorrower(
      photo: json['photo'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      clusterId: json['clusterId'] as String? ?? '',
      fatherName: json['fatherName'] as String? ?? '',
      segment: json['segment'] as String? ?? '',
      segmentSubType: json['segmentSubType'] as String? ?? '',
      isIndividual: json['isIndividual'] as bool? ?? false,
      constitution: json['constitution'] as String? ?? '',
      representativeDesignation:
          json['representativeDesignation'] as String? ?? '',
      representativeEmail: json['representativeEmail'] as String? ?? '',
      representativeMobileNo: json['representativeMobileNo'] as String? ?? '',
      representativeName: json['representativeName'] as String? ?? '',
      entityName: json['entityName'] as String? ?? '',
      contactAddress: (json['contactAddress'] as List<dynamic>?)
              ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      contactNumber: (json['contactNumber'] as List<dynamic>?)
              ?.map((e) => ContactNumber.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      uCic: json['ucic'] as String? ?? '',
    );

Map<String, dynamic> _$PrimaryBorrowerToJson(PrimaryBorrower instance) =>
    <String, dynamic>{
      'photo': instance.photo,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'clusterId': instance.clusterId,
      'isIndividual': instance.isIndividual,
      'representativeName': instance.representativeName,
      'constitution': instance.constitution,
      'entityName': instance.entityName,
      'representativeDesignation': instance.representativeDesignation,
      'representativeMobileNo': instance.representativeMobileNo,
      'representativeEmail': instance.representativeEmail,
      'fatherName': instance.fatherName,
      'segment': instance.segment,
      'segmentSubType': instance.segmentSubType,
      'ucic': instance.uCic,
      'contactAddress': instance.contactAddress,
      'contactNumber': instance.contactNumber,
    };

ContactNumber _$ContactNumberFromJson(Map<String, dynamic> json) =>
    ContactNumber(
      phoneNumber: json['phoneNumber'] as String? ?? '',
      type: json['type'] as String? ?? '',
      isContactNumberValid: json['isContactNumberValid'] as bool? ?? false,
    );

Map<String, dynamic> _$ContactNumberToJson(ContactNumber instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'type': instance.type,
      'isContactNumberValid': instance.isContactNumberValid,
    };

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      addressLine1: json['addressLine1'] as String? ?? '',
      addressLine2: json['addressLine2'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      type: json['type'] as String? ?? '',
      isAddressValid: json['isAddressValid'] as bool? ?? false,
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'city': instance.city,
      'state': instance.state,
      'type': instance.type,
      'isAddressValid': instance.isAddressValid,
    };

CoBorrowers _$CoBorrowersFromJson(Map<String, dynamic> json) => CoBorrowers(
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      contactNumber: (json['contactNumber'] as List<dynamic>?)
              ?.map((e) => ContactNumber.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      contactAddress: (json['contactAddress'] as List<dynamic>?)
              ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$CoBorrowersToJson(CoBorrowers instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'contactAddress': instance.contactAddress,
      'contactNumber': instance.contactNumber,
    };

LoanDetails _$LoanDetailsFromJson(Map<String, dynamic> json) => LoanDetails(
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      aic: (json['aic'] as num?)?.toDouble() ?? 0.0,
      amountCollectedTillDate:
          (json['amountCollectedTillDate'] as num?)?.toDouble() ?? 0.0,
      amountFinanced: (json['amountFinanced'] as num?)?.toDouble() ?? 0.0,
      cashHandlingCharges:
          (json['cashHandlingCharges'] as num?)?.toDouble() ?? 0.0,
      chequeReturnCharges:
          (json['chequeReturnCharges'] as num?)?.toDouble() ?? 0.0,
      collectionPropensity: json['collectionPropensity'] as String? ?? '',
      contractStatus: json['contractStatus'] as String? ?? '',
      contractType: json['contractType'] as String? ?? '',
      currentDPD: json['currentDPD'] as String? ?? '',
      installmentAmount: (json['installmentAmout'] as num?)?.toDouble() ?? 0.0,
      deliquencyString: json['deliquencyString'] as String? ?? '',
      disposalLossDate: json['disposalLossDate'] as String? ?? '',
      dueDate: json['dueDate'] as String? ?? '',
      dueDay: json['dueDay'] as String? ?? '',
      frequency: json['frequency'] as String? ?? '',
      futureSOH: (json['futureSOH'] as num?)?.toDouble() ?? 0.0,
      instalmentType: json['instalmentType'] as String? ?? '',
      legalCharges: (json['legalCharges'] as num?)?.toDouble() ?? 0.0,
      lineOfBusiness: json['lineOfBusiness'] as String? ?? '',
      loanAmount: (json['loanAmount'] as num?)?.toDouble() ?? 0.0,
      loanDate: json['loanDate'] as String? ?? '',
      loanRate: (json['loanRate'] as num?)?.toDouble() ?? 0.0,
      loanTenure: json['loanTenure'] as int? ?? 0,
      nextInstallmentAmount:
          (json['nextInstallmentAmout'] as num?)?.toDouble() ?? 0.0,
      nextInstallmentDate: json['nextInstallmentDate'] as String? ?? '',
      noOfInstallments: json['noOfInstallments'] as int? ?? 0,
      noOfInstallmentsPaid: json['noOfInstallmentsPaid'] as int? ?? 0,
      npaCategory: json['npaCategory'] as String? ?? '',
      openingDPD: json['openingDPD'] as String? ?? '',
      peakAgeing: json['peakAgeing'] as int? ?? 0,
      repaymentSchedule: (json['repaymentSchedule'] as List<dynamic>?)
              ?.map(
                  (e) => RepaymentSchedule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalOverdue: (json['totalOverdue'] as num?)?.toDouble() ?? 0.0,
      vehicleReleaseCharges:
          (json['vehicleReleaseCharges'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$LoanDetailsToJson(LoanDetails instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'lineOfBusiness': instance.lineOfBusiness,
      'contractType': instance.contractType,
      'loanDate': instance.loanDate,
      'loanAmount': instance.loanAmount,
      'noOfInstallments': instance.noOfInstallments,
      'frequency': instance.frequency,
      'installmentAmout': instance.installmentAmount,
      'nextInstallmentAmout': instance.nextInstallmentAmount,
      'nextInstallmentDate': instance.nextInstallmentDate,
      'futureSOH': instance.futureSOH,
      'contractStatus': instance.contractStatus,
      'openingDPD': instance.openingDPD,
      'currentDPD': instance.currentDPD,
      'peakAgeing': instance.peakAgeing,
      'amountCollectedTillDate': instance.amountCollectedTillDate,
      'noOfInstallmentsPaid': instance.noOfInstallmentsPaid,
      'totalOverdue': instance.totalOverdue,
      'chequeReturnCharges': instance.chequeReturnCharges,
      'aic': instance.aic,
      'legalCharges': instance.legalCharges,
      'vehicleReleaseCharges': instance.vehicleReleaseCharges,
      'cashHandlingCharges': instance.cashHandlingCharges,
      'npaCategory': instance.npaCategory,
      'disposalLossDate': instance.disposalLossDate,
      'deliquencyString': instance.deliquencyString,
      'collectionPropensity': instance.collectionPropensity,
      'dueDay': instance.dueDay,
      'dueDate': instance.dueDate,
      'instalmentType': instance.instalmentType,
      'amountFinanced': instance.amountFinanced,
      'loanTenure': instance.loanTenure,
      'loanRate': instance.loanRate,
      'repaymentSchedule': instance.repaymentSchedule,
    };

RepaymentSchedule _$RepaymentScheduleFromJson(Map<String, dynamic> json) =>
    RepaymentSchedule(
      installmentNo: json['installmentNo'] as int? ?? 0,
      installmentDate: json['installmentDate'] as String? ?? '',
      installmentAmount: (json['installmentAmout'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$RepaymentScheduleToJson(RepaymentSchedule instance) =>
    <String, dynamic>{
      'installmentNo': instance.installmentNo,
      'installmentDate': instance.installmentDate,
      'installmentAmout': instance.installmentAmount,
    };

Guarantors _$GuarantorsFromJson(Map<String, dynamic> json) => Guarantors(
      firstName: json['firstName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      permanentAddress: json['permanentAddress'] == null
          ? null
          : Address.fromJson(json['permanentAddress'] as Map<String, dynamic>),
      contactAddress: (json['contactAddress'] as List<dynamic>?)
              ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      contactNumber: (json['contactNumber'] as List<dynamic>?)
              ?.map((e) => ContactNumber.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$GuarantorsToJson(Guarantors instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'permanentAddress': instance.permanentAddress,
      'contactAddress': instance.contactAddress,
      'contactNumber': instance.contactNumber,
    };

LinkedLoanDetails _$LinkedLoanDetailsFromJson(Map<String, dynamic> json) =>
    LinkedLoanDetails(
      businessLine: json['businessLine'] as String? ?? '',
      noOfAccounts: json['noOfAccounts'] as int? ?? 0,
      npcBdDlCaseCount: json['npc/bd/dl'] as int? ?? 0,
      amountOverdue: (json['amountOverdue'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$LinkedLoanDetailsToJson(LinkedLoanDetails instance) =>
    <String, dynamic>{
      'businessLine': instance.businessLine,
      'noOfAccounts': instance.noOfAccounts,
      'npc/bd/dl': instance.npcBdDlCaseCount,
      'amountOverdue': instance.amountOverdue,
    };

BureauHistory _$BureauHistoryFromJson(Map<String, dynamic> json) =>
    BureauHistory(
      offUsLastPaymentDate: json['offusLastPaymentDate'] as String? ?? '',
      offUsLastPaymentAmount:
          (json['offusLastPaymentAmount'] as num?)?.toDouble() ?? 0.0,
      offUsDefaultDate: json['offusDefaultDate'] as String? ?? '',
      offUsDefaultDPD: json['offusDefaultDPD'] as String? ?? '',
      productType: json['productType'] as String? ?? '',
      writtenOff: json['writtenoff'] as String? ?? '',
      suitFiledAndWilfulDefaulter:
          json['SuitfiledandWilfulDefaulter'] as String? ?? '',
      bureauAddress: (json['bureauAddress'] as List<dynamic>?)
              ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      bureauContactDetails: (json['bureauContactDetails'] as List<dynamic>?)
              ?.map((e) => ContactNumber.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$BureauHistoryToJson(BureauHistory instance) =>
    <String, dynamic>{
      'offusLastPaymentDate': instance.offUsLastPaymentDate,
      'offusLastPaymentAmount': instance.offUsLastPaymentAmount,
      'offusDefaultDate': instance.offUsDefaultDate,
      'offusDefaultDPD': instance.offUsDefaultDPD,
      'productType': instance.productType,
      'writtenoff': instance.writtenOff,
      'SuitfiledandWilfulDefaulter': instance.suitFiledAndWilfulDefaulter,
      'bureauAddress': instance.bureauAddress,
      'bureauContactDetails': instance.bureauContactDetails,
    };

VehicleDetails _$VehicleDetailsFromJson(Map<String, dynamic> json) =>
    VehicleDetails(
      serialNumber: json['serialNumber'] as String? ?? '',
      rcUpdated: json['rcUpdated'] as bool? ?? false,
      vehicleColour: json['vehicleColour'] as String? ?? '',
      vehicleManufacturingYear:
          json['vehicleManufacturingYear'] as String? ?? '',
    );

Map<String, dynamic> _$VehicleDetailsToJson(VehicleDetails instance) =>
    <String, dynamic>{
      'serialNumber': instance.serialNumber,
      'rcUpdated': instance.rcUpdated,
      'vehicleColour': instance.vehicleColour,
      'vehicleManufacturingYear': instance.vehicleManufacturingYear,
    };
