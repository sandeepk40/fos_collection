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
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountDetailsResponseModelToJson(
        AccountDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.accountData,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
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
      accountType: json['accountType'] as String? ?? '',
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
      locationHistory: json['locationHistory'] == null
          ? null
          : LocationHistory.fromJson(
              json['locationHistory'] as Map<String, dynamic>),
      loanAccountBranchCode: json['branchCode'] as String? ?? '',
      allocatedUser: json['allocatedUser'] as String? ?? '',
      vehicleDetails: json['vehicleDetails'] == null
          ? null
          : VehicleDetails.fromJson(
              json['vehicleDetails'] as Map<String, dynamic>),
      allocatedToCurrentUser: json['allocatedToCurrentUser'] as bool? ?? false,
      showLinkedLoanUpdate: json['showLinkedLoanUpdates'] as bool? ?? false,
      isPresettlementApproved:
          json['isPresettlementApproved'] as bool? ?? false,
      isSettlementApproved: json['isSettlementApproved'] as bool? ?? false,
      settlementValidTill: json['settlementvalidtill'] as String? ?? '',
      loanBankAccount: json['loanBankAccount'] == null
          ? null
          : LoanBankAccount.fromJson(
              json['loanBankAccount'] as Map<String, dynamic>),
      isRepaymentAboveTwoLakh: json['isRepaymentAboveTwoLakh'] as bool?,
      srVisitReqStat: json['srVisitReqStat'] as String? ?? '',
      srVisitStatusDspDate: json['srVisitStatusDspDate'] as String? ?? '',
      fILocationHistory: (json['fiLocationHistory'] as List<dynamic>?)
              ?.map(
                  (e) => FILocationHistory.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      srVisitStatusExpDate: json['srVisitStatusExpDate'] as String? ?? '',
    );

Map<String, dynamic> _$AccountDetailsDataToJson(AccountDetailsData instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'accountType': instance.accountType,
      'primaryBorrower': instance.primaryBorrower,
      'coborrowers': instance.coBorrowers,
      'loanDetails': instance.loanDetails,
      'guarantors': instance.guarantors,
      'linkedLoans': instance.linkedLoanDetails,
      'bureau': instance.bureauHistory,
      'vehicleDetails': instance.vehicleDetails,
      'locationHistory': instance.locationHistory,
      'branchCode': instance.loanAccountBranchCode,
      'fiLocationHistory': instance.fILocationHistory,
      'allocatedUser': instance.allocatedUser,
      'allocatedToCurrentUser': instance.allocatedToCurrentUser,
      'isPresettlementApproved': instance.isPresettlementApproved,
      'showLinkedLoanUpdates': instance.showLinkedLoanUpdate,
      'isSettlementApproved': instance.isSettlementApproved,
      'settlementvalidtill': instance.settlementValidTill,
      'loanBankAccount': instance.loanBankAccount,
      'isRepaymentAboveTwoLakh': instance.isRepaymentAboveTwoLakh,
      'srVisitReqStat': instance.srVisitReqStat,
      'srVisitStatusDspDate': instance.srVisitStatusDspDate,
      'srVisitStatusExpDate': instance.srVisitStatusExpDate,
    };

PrimaryBorrower _$PrimaryBorrowerFromJson(Map<String, dynamic> json) =>
    PrimaryBorrower(
      photo: json['photo'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      clusterId: json['clusterId'] as String? ?? '',
      fatherName: json['fatherName'] as String? ?? '',
      segment: json['segmentName'] as String? ?? '',
      segmentSubType: json['subTypeSegmentName'] as String? ?? '',
      isIndividual: json['isIndividual'] as bool? ?? false,
      constitution: json['constitution'] as String? ?? '',
      representativeDesignation:
          json['representativeDesignation'] as String? ?? '',
      representativeEmail: json['representativeEmail'] as String? ?? '',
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
      'representativeEmail': instance.representativeEmail,
      'fatherName': instance.fatherName,
      'segmentName': instance.segment,
      'subTypeSegmentName': instance.segmentSubType,
      'ucic': instance.uCic,
      'contactAddress': instance.contactAddress,
      'contactNumber': instance.contactNumber,
    };

ContactNumber _$ContactNumberFromJson(Map<String, dynamic> json) =>
    ContactNumber(
      primaryBorrowerContactNumberId:
          (json['primaryBorrowerContactNumberId'] as num?)?.toInt() ?? 0,
      phoneNumber: json['phoneNumber'] as String? ?? '',
      type: json['type'] as String? ?? '',
      isMobileNo: json['isMobileNo'] as bool? ?? false,
      isContactNumberValid: json['invalidContactNumber'] as bool? ?? false,
      isUnverified: json['isUnverified'] as bool? ?? false,
    );

Map<String, dynamic> _$ContactNumberToJson(ContactNumber instance) =>
    <String, dynamic>{
      'primaryBorrowerContactNumberId': instance.primaryBorrowerContactNumberId,
      'phoneNumber': instance.phoneNumber,
      'type': instance.type,
      'invalidContactNumber': instance.isContactNumberValid,
      'isMobileNo': instance.isMobileNo,
      'isUnverified': instance.isUnverified,
    };

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      addressLine1: json['addressLine1'] as String? ?? '',
      addressLine2: json['addressLine2'] as String? ?? '',
      addressLine3: json['addressLine3'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      type: json['type'] as String? ?? '',
      isAddressValid: json['addressValid'] as bool? ?? false,
      zipCode: json['zipCode'] as String? ?? '',
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'city': instance.city,
      'state': instance.state,
      'type': instance.type,
      'addressValid': instance.isAddressValid,
      'zipCode': instance.zipCode,
    };

CoBorrowers _$CoBorrowersFromJson(Map<String, dynamic> json) => CoBorrowers(
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      mobileNumber: json['mobileNumber'] as String? ?? '',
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
      'mobileNumber': instance.mobileNumber,
    };

LoanDetails _$LoanDetailsFromJson(Map<String, dynamic> json) => LoanDetails(
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      aic: (json['aic'] as num?)?.toDouble() ?? 0.0,
      amountCollectedTillDate:
          (json['amountCollectedTillDate'] as num?)?.toDouble() ?? 0.0,
      amountFinanced: (json['amountFinanced'] as num?)?.toDouble() ?? 0.0,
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
      aum: (json['aum'] as num?)?.toDouble() ?? 0.0,
      instalmentType: json['instalmentType'] as String? ?? '',
      legalCharges: (json['legalCharges'] as num?)?.toDouble() ?? 0.0,
      lineOfBusiness: json['lineOfBusiness'] as String? ?? '',
      loanAmount: (json['loanAmount'] as num?)?.toDouble() ?? 0.0,
      loanDate: json['loanDate'] as String? ?? '',
      loanRate: json['loanRate'] as String? ?? '',
      loanTenure: (json['loanTenure'] as num?)?.toInt() ?? 0,
      nextInstallmentAmount:
          (json['nextInstallmentAmout'] as num?)?.toDouble() ?? 0.0,
      nextInstallmentDate: json['nextInstallmentDate'] as String? ?? '',
      noOfInstallments: (json['noOfInstallments'] as num?)?.toInt() ?? 0,
      noOfInstallmentsPaid: (json['noOfInstallmentPaid'] as num?)?.toInt() ?? 0,
      npaCategory: json['npaCategory'] as String? ?? '',
      openingDPD: json['openingDPD'] as String? ?? '',
      peakAgeing: (json['peakAgeing'] as num?)?.toInt() ?? 0,
      totalOverdue: (json['totalOverdue'] as num?)?.toDouble() ?? 0.0,
      currentDemand: (json['currentDemand'] as num?)?.toDouble() ?? 0.0,
      overdueDemand: (json['overdueDemand'] as num?)?.toDouble() ?? 0.0,
      currentAgeing: (json['currentAgeing'] as num?)?.toInt() ?? 0,
      openingAgeing: (json['openingAgeing'] as num?)?.toInt() ?? 0,
      vehicleReleaseCharges:
          (json['vehicleReleaseCharges'] as num?)?.toDouble() ?? 0.0,
      repoStatus: json['repoStatus'] as String? ?? '',
      legalInitiated: json['legalInitiated'] as bool? ?? false,
      legalInitiatedDate: json['legalInitiatedDate'] as String? ?? '',
      repossessionDate: json['repossessionDate'] as String? ?? '',
    )..nachStatus = json['nachStatus'] as String? ?? '';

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
      'aum': instance.aum,
      'contractStatus': instance.contractStatus,
      'openingDPD': instance.openingDPD,
      'currentDPD': instance.currentDPD,
      'peakAgeing': instance.peakAgeing,
      'amountCollectedTillDate': instance.amountCollectedTillDate,
      'noOfInstallmentPaid': instance.noOfInstallmentsPaid,
      'totalOverdue': instance.totalOverdue,
      'currentDemand': instance.currentDemand,
      'overdueDemand': instance.overdueDemand,
      'openingAgeing': instance.openingAgeing,
      'currentAgeing': instance.currentAgeing,
      'chequeReturnCharges': instance.chequeReturnCharges,
      'aic': instance.aic,
      'legalCharges': instance.legalCharges,
      'vehicleReleaseCharges': instance.vehicleReleaseCharges,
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
      'repoStatus': instance.repoStatus,
      'legalInitiated': instance.legalInitiated,
      'nachStatus': instance.nachStatus,
      'legalInitiatedDate': instance.legalInitiatedDate,
      'repossessionDate': instance.repossessionDate,
    };

RepaymentSchedule _$RepaymentScheduleFromJson(Map<String, dynamic> json) =>
    RepaymentSchedule(
      installmentNo: (json['installmentNo'] as num?)?.toInt() ?? 0,
      installmentDate: json['installmentDate'] as String? ?? '',
      installmentAmount: (json['installmentAmount'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$RepaymentScheduleToJson(RepaymentSchedule instance) =>
    <String, dynamic>{
      'installmentNo': instance.installmentNo,
      'installmentDate': instance.installmentDate,
      'installmentAmount': instance.installmentAmount,
    };

FILocationHistory _$FILocationHistoryFromJson(Map<String, dynamic> json) =>
    FILocationHistory(
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$FILocationHistoryToJson(FILocationHistory instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

Guarantors _$GuarantorsFromJson(Map<String, dynamic> json) => Guarantors(
      firstName: json['firstName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      mobileNumber: json['mobileNumber'] as String? ?? '',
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
      'contactAddress': instance.contactAddress,
      'contactNumber': instance.contactNumber,
      'mobileNumber': instance.mobileNumber,
    };

LinkedLoanDetails _$LinkedLoanDetailsFromJson(Map<String, dynamic> json) =>
    LinkedLoanDetails(
      businessLine: json['businessLine'] as String? ?? '',
      noOfAccounts: (json['noOfAccounts'] as num?)?.toInt() ?? 0,
      npcBdDlCaseCount: (json['npcBdDl'] as num?)?.toInt() ?? 0,
      amountOverdue: (json['amountOverdue'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$LinkedLoanDetailsToJson(LinkedLoanDetails instance) =>
    <String, dynamic>{
      'businessLine': instance.businessLine,
      'noOfAccounts': instance.noOfAccounts,
      'npcBdDl': instance.npcBdDlCaseCount,
      'amountOverdue': instance.amountOverdue,
    };

BureauHistory _$BureauHistoryFromJson(Map<String, dynamic> json) =>
    BureauHistory(
      offUsLastPaymentDate: json['offusLastPaymentDate'] as String? ?? '',
      bureauAsOnDate: json['bureauAsOnDate'] as String? ?? '',
      offUsLastPaymentAmount:
          (json['offusLastPaymentAmount'] as num?)?.toDouble() ?? 0.0,
      offUsDefaultDate: json['offusDefaultDate'] as String? ?? '',
      offUsDefaultDPD: (json['offusDefaultDPD'] as num?)?.toInt() ?? 0,
      productType: json['productType'] as String? ?? '',
      writtenOff: json['writtenoff'] as bool? ?? false,
      suitFiledAndWilfulDefaulter:
          json['SuitfiledandWilfulDefaulter'] as bool? ?? false,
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
      'bureauAsOnDate': instance.bureauAsOnDate,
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
      makeAndModel: json['vehicleMakeAndModel'] as String? ?? '',
      rcUpdated: json['rcUpdated'] as bool? ?? false,
      vehicleColour: json['vehicleColour'] as String? ?? '',
      vehicleManufacturingYear:
          (json['vehicleManufacturingYear'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$VehicleDetailsToJson(VehicleDetails instance) =>
    <String, dynamic>{
      'serialNumber': instance.serialNumber,
      'vehicleMakeAndModel': instance.makeAndModel,
      'rcUpdated': instance.rcUpdated,
      'vehicleColour': instance.vehicleColour,
      'vehicleManufacturingYear': instance.vehicleManufacturingYear,
    };

LocationHistory _$LocationHistoryFromJson(Map<String, dynamic> json) =>
    LocationHistory(
      lastVisitedAddress: json['lastVisitedAddress'] == null
          ? null
          : LocationHistoryDetails.fromJson(
              json['lastVisitedAddress'] as Map<String, dynamic>),
      lastReceiptGenerationAddress: json['lastReceiptGenerationAddress'] == null
          ? null
          : LocationHistoryDetails.fromJson(
              json['lastReceiptGenerationAddress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LocationHistoryToJson(LocationHistory instance) =>
    <String, dynamic>{
      'lastVisitedAddress': instance.lastVisitedAddress,
      'lastReceiptGenerationAddress': instance.lastReceiptGenerationAddress,
    };

LocationHistoryDetails _$LocationHistoryDetailsFromJson(
        Map<String, dynamic> json) =>
    LocationHistoryDetails(
      contactAddress: json['contactAddress'] as String? ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$LocationHistoryDetailsToJson(
        LocationHistoryDetails instance) =>
    <String, dynamic>{
      'contactAddress': instance.contactAddress,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

LoanBankAccount _$LoanBankAccountFromJson(Map<String, dynamic> json) =>
    LoanBankAccount(
      loanBankAccountDetailsId:
          (json['loanbankaccountdetailsid'] as num?)?.toInt() ?? 0,
      loanAccountNumber: json['loanaccountnumber'] as String? ?? '',
      accountHolderName: json['accountholdername'] as String? ?? '',
      bankAccountNumber: json['bankaccountnumber'] as String? ?? '',
      bankAccountType: json['bankaccounttype'] as String? ?? '',
      bankAccountName: json['bankaccountname'] as String? ?? '',
      customerType: json['customertype'] as String? ?? '',
      ifscCode: json['ifsccode'] as String? ?? '',
      bankAccountStatus: json['bankaccountstatus'] as String? ?? '',
      nachStatus: json['nachstatus'] as String? ?? '',
      nachInitiatedDate: json['nachinitiateddate'] as String? ?? '',
    );

Map<String, dynamic> _$LoanBankAccountToJson(LoanBankAccount instance) =>
    <String, dynamic>{
      'loanbankaccountdetailsid': instance.loanBankAccountDetailsId,
      'loanaccountnumber': instance.loanAccountNumber,
      'accountholdername': instance.accountHolderName,
      'bankaccountnumber': instance.bankAccountNumber,
      'bankaccounttype': instance.bankAccountType,
      'bankaccountname': instance.bankAccountName,
      'customertype': instance.customerType,
      'ifsccode': instance.ifscCode,
      'bankaccountstatus': instance.bankAccountStatus,
      'nachstatus': instance.nachStatus,
      'nachinitiateddate': instance.nachInitiatedDate,
    };
