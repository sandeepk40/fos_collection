enum CaseType { pd, sbc, hbc, npc, bd, dl }

enum RiskType { veryLowRisk, lowRisk, mediumRisk, highRisk, veryHighRisk, none }

enum APIName { recordPrint, addClaims }

enum ContactActionItemType {
  call,
  whatsApp,
  sms,
  location,
  viewStatCard,
  recordPTPMOM,
  collectPayment,
  paymentLink
}

enum ContactsHpaSearchType { contactAddress, contactNumber }

enum AccAccordionType {
  borrowerDetails,
  loanDetails,
  vehicleCollateralDetails,
  linkedLoanDetails,
  legalHistory,
  paymentHistory,
  locationHistory,
  bureauHistory,
  fILocationHistory,
  vehicleLocationHistory
}

enum PTPMoMHistoryFields {
  ptpAmount,
  followUpDate,
  contactNumber,
  contactAddress,
  comments,
  deathCertificate,
  isVehicleSeen,
  fir,
  none
}

enum PTPMoMFields {
  amount,
  ptpDate,
  time,
  chooseAddress,
  haveYouSeenVehicle,
  contactNumber,
  addComment,
  superVisorVisit,
  pleaseMention,
  proofOfVisitType,
  imageProof,
  vehicleInsurance,
  haveYouSeenInsuranceClaimForm,
  haveYouSeenFIR,
  vehicleSeized,
  deathCertificate,
  consentLetter,
  medicalReport,
  fir,
  notaryAgreement,
  govtLetterForVehicleSeize,
  haveYouSeenCollateral,
  surrenderLetter,
  none
}

enum DepositionChipFilterType {
  cash,
  cashOffline,
  dD,
  cheque,
  receiptsWithError
}

enum PtpMomHistoryAttachmentTypes {
  deathCertificate,
  fir,
  vehicleDocument,
  insuranceClaim,
  imageProof,
  medicalReport,
  notaryAgreement,
  vehicleSeizeDocument,
  consentLetter,
  vehicleInsuranceImage,
}

enum DispositionHistoryFilterType { ptpHistory, allMom }

enum DispositionHistoryActionCodes {
  ptp("PTP"),
  ptpWalkInBr("PTP_WALKIN_BR");

  final String actionCode;

  const DispositionHistoryActionCodes(this.actionCode);
}

enum CalendarEventType {
  highIntensity,
  lowIntensity,
  noIntensity,
}

enum CalendarWeekDay {
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday,
  sunday
}

enum CalendarNudgeType { highActivity, lowActivity, none }

enum CalendarActivityType { ptp, cycleDue, followUp, all }

enum FileType { pdf, image }

enum ViewPayInSlipType {
  all,
  created,
  rejected,
  pending,
  completed,
}

enum SuperVisorVisitStatusTypes {
  hide,
  disable,
  enable,
}

enum CustomerTraceableStatusTypes { customerTraceable, customerNotTraceable }

enum DocSubTypes {
  recallNotice("RECALLNOTICE"),
  demandNotice("DEMANDNOTICE"),
  arbNotice("ARBNOTICE");

  const DocSubTypes(this.typeName);

  final String typeName;
}

enum AlertType {
  preApprovedSettlement,
  settlement,
  legalInitiated,
  repossessStatus,
  aicPendingStatus,
  linkedLoans,
  nachStatus,
  rcUpdateStatus,
  none,
}

enum NachCurrentStatusTypes {
  active,
  inActive,
  pending,
  declined,
  rejected,
  initiated,
  none;
}

enum AddContactNumberOperations {
  verify,
  add,
  addAndVerify,
}

enum RectifyReceiptType { currentReceipt, rejectedReceipt, unBatchedReceipt }

enum ConsumedLimitType { apiFailed, withInLimit, exceedLimit }
