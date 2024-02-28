enum RecordPtpFieldSelect {
  modeOfContact,
  personContacted,
  disposition,
  subDisposition,
  amount,
  date,
  calenderDate,
  time,
  address,
  contact,
  comments,
  haveYouSeen,
  vehicleWith,
  vehicleImages,
  vehicleInsuranceImages,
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
  sendPaymentLinkCall,
  sendPaymentLinkVisit,
  collectPaymentCall,
  collectPaymentVisit,
}

enum RecordPtpStateStatus { initial, updateField, loading }

enum UploadMediaType {
  vehicleImage,
  insuranceClaimImage,
  proofOfImage,
  firImage,
  deathCertificateImage,
  vehicleInsuranceImages,
}
