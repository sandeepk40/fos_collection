enum CaseType { PD, SBC, HBC, NPC, BD, DL }

enum RiskType { veryLowRisk, lowRisk, mediumRisk, highRisk, veryHighRisk, none }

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

enum AccAccordionType {
  borrowerDetails,
  loanDetails,
  vehicleCollateralDetails,
  linkedLoanDetails,
  legalHistory,
  paymentHistory,
  locationHistory,
  bureauHistory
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
  haveYouSeenInsuranceClaimForm,
  haveYouSeenFIR,
  vehicleSeized,
  deathCertificate,
  none
}

enum DepositionChipFilterType { cash, dD, cheque, receiptsWithError }

enum DispositionHistoryFilterType { ptpHistory, allMom }

enum DispositionHistoryActionCodes { PTP, PTP_WALKIN_BR }

enum CalendarEventType {
  highRisk,
  mediumRisk,
  lowRisk,
  noRisk,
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
