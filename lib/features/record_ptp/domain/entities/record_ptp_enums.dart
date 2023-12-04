enum RecordPtpFieldSelect {
  modeOfContact,
  personContacted,
  disposition,
  subDisposition,
  amount,
  date,
  time,
  address,
  contact,
  comments,
  haveYouSeen,
  vehicleWith,
  vehicleImages,
  insuranceClaimFormImages,
  deathCertificateImages,
  firImages,
  proofOfVisit,
  haveSeenInsuranceClaimForm,
  haveYouSeenFIR,
  proofIfImages,
  mentionText,
  supervisorVisit
}

enum RecordPtpWhichForm {
  promiseToPayCall,
  promiseToPayWalkInBranchCall,
  followupCall,
  promiseToPayVisit,
  promiseToPayWalkInBranchVisit,
  followupVisit,
  customerNonContactableCall,
  customerNonContactableVisit,
  willNotPayCall,
  canNotPayCall,
  willNotPayVisit,
  canNotPayVisit,
  paymentDoneByCustomerCall,
  paymentDoneByCustomerVisit,
}

enum RecordPTPButton { viewSOS, submit, proceed }

enum RecordPtpStateStatus { initial, updateField, loading }
