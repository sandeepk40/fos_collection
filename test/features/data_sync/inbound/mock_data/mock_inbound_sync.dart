import "dart:convert";

import "package:fos_collection/features/accounts/account_details/data/model/payment_history_response_model.dart";
import "package:fos_collection/features/payment/data/model/receipt_number_res_model.dart";

const String allocatedAccountOfflineRespSuccessJsonString = """
{
   "status":"success",
   "data":{
      "allocatedAccounts":[
         {
            "firstName":"Rahul",
            "middleName":"Damodar",
            "fatherName":"Damodar",
            "lastName":"Sthul",
            "loanAccountNumber":"LOREM123456354",
            "overdueDemand":3000.0,
            "currentDemand":1000.0,
            "riskRating":"Very Low Risk",
            "dueDate":"27 Sep 2023",
            "openingDPD":"",
            "currentDPD":"",
            "badDebtDate":"",
            "lastEMIDate":"27 Sep 2023",
            "accountStatus":"PD",
            "openPTP":true,
            "brokenPTP":false,
            "allocationDate":"21 Sep 2023",
            "assetClassification-NPA":true,
            "partiallyPaid":false,
            "unpaidForThisMonth":true,
            "lastRecieptDate":"22 Apr 2023",
            "nextDueDay":"22",
            "ageing":3,
            "paymentFrequency":"Monthly",
            "disposalLossDate":"21 Jul 2022",
            "TotalOutstanding":10034.0,
            "disposalLossAmount":5000.0,
            "nachStatus":true,
            "nonStarter":false,
            "supervisorVisit":false,
            "isPresettlementApproved":true,
            "isSettlementApproved":false,
            "isCCReferred":false,
            "ccReferredDate":"29 Sep 2023",
            "30+6onBooks":false,
            "isFollowup":true,
            "forwardFlow":true,
            "rollBack":false,
            "normalised":true,
            "stabilised":true,
            "fullyPaid":true,
            "lastTwoMonthNoMovement":false,
            "lastThreeMonthNoMovement":false,
            "newAllocation":false,
            "legalInitiated":false,
            "aic":0.00,
            "contactAddress":[
               {
                  "primaryBorrowerAddressId":7333,
                  "primaryBorrowerAddressType":"PERMANENT",
                  "addressLine1":"NO S.F 98PERUMALPURAM BRANCH POST OFFICETUCKERAMMALPURAMNAGERCOIL MAIN ROADMUTHUR REDDIARPATTIPALAYAMKOTTAI TLKTAMIL NADU627007",
                  "addressLine2":null,
                  "addressLine3":null,
                  "city":null,
                  "state":null,
                  "invalidAddress":false
               }
            ],
            "contactNumbers":[
               {
                  "primaryBorrowerContactNumberId":4215,
                  "primaryBorrowerContactNumberType":"PRIMARYMOBILENO",
                  "contactNumber":"9619803979",
                  "isMobileNo":null,
                  "invalidContactNumber":false
               }
            ],
            "vehicleDetails":{
               "vehicleMakeAndModel":"MAHINDRA BOLERO NEO N10"
            },
            "loanDetails":{
               "loanAccountNumber":"9053065",
               "nextInstallmentAmout":73360
            }
         },
         {
            "firstName":"Rahul",
            "middleName":"Damodar",
            "fatherName":"Damodar",
            "lastName":"Sthul",
            "loanAccountNumber":"LOREM123456355",
            "overdueDemand":3000.0,
            "currentDemand":1000.0,
            "riskRating":"Low Risk",
            "dueDate":"27 Sep 2023",
            "openingDPD":"",
            "currentDPD":"",
            "badDebtDate":"",
            "lastEMIDate":"27 Sep 2023",
            "accountStatus":"SBC",
            "openPTP":true,
            "brokenPTP":false,
            "allocationDate":"21 Sep 2023",
            "assetClassification-NPA":true,
            "partiallyPaid":false,
            "unpaidForThisMonth":true,
            "lastRecieptDate":"22 Apr 2023",
            "nextDueDay":"22",
            "ageing":3,
            "paymentFrequency":"Quarterly",
            "disposalLossDate":"21 Jul 2022",
            "TotalOutstanding":10034.0,
            "disposalLossAmount":5000.0,
            "nachStatus":true,
            "nonStarter":false,
            "supervisorVisit":false,
            "isPresettlementApproved":true,
            "isSettlementApproved":false,
            "isCCReferred":false,
            "ccReferredDate":"29 Sep 2023",
            "30+6onBooks":false,
            "isFollowup":true,
            "forwardFlow":true,
            "rollBack":false,
            "normalised":true,
            "stabilised":true,
            "fullyPaid":true,
            "lastTwoMonthNoMovement":false,
            "lastThreeMonthNoMovement":false,
            "newAllocation":false,
            "legalInitiated":false,
            "aic":0.00
         },
         {
            "firstName":"Rahul",
            "middleName":"Damodar",
            "fatherName":"Damodar",
            "lastName":"Sthul",
            "loanAccountNumber":"LOREM123456356",
            "overdueDemand":3000.0,
            "currentDemand":1000.0,
            "riskRating":"Medium Risk",
            "dueDate":"27 Sep 2023",
            "openingDPD":"",
            "currentDPD":"",
            "badDebtDate":"",
            "lastEMIDate":"27 Sep 2023",
            "accountStatus":"HBC",
            "openPTP":true,
            "brokenPTP":false,
            "allocationDate":"21 Sep 2023",
            "assetClassification-NPA":true,
            "partiallyPaid":false,
            "unpaidForThisMonth":true,
            "lastRecieptDate":"22 Apr 2023",
            "nextDueDay":"22",
            "ageing":3,
            "paymentFrequency":"Half-yearly",
            "disposalLossDate":"21 Jul 2022",
            "TotalOutstanding":10034.0,
            "disposalLossAmount":5000.0,
            "nachStatus":true,
            "nonStarter":false,
            "supervisorVisit":false,
            "isPresettlementApproved":true,
            "isSettlementApproved":false,
            "isCCReferred":true,
            "ccReferredDate":"29 Sep 2023",
            "30+6onBooks":false,
            "isFollowup":true,
            "forwardFlow":true,
            "rollBack":false,
            "normalised":true,
            "stabilised":true,
            "fullyPaid":true,
            "lastTwoMonthNoMovement":false,
            "lastThreeMonthNoMovement":false,
            "newAllocation":false,
            "legalInitiated":false,
            "aic":0.00
         },
         {
            "firstName":"Sachin",
            "middleName":"Saxena",
            "fatherName":"Saxena",
            "lastName":"Saxena",
            "loanAccountNumber":"LOREM123456357",
            "overdueDemand":3000.0,
            "currentDemand":1000.0,
            "riskRating":"High Risk",
            "dueDate":"27 Sep 2023",
            "openingDPD":"",
            "currentDPD":"",
            "badDebtDate":"27 Sep 2023",
            "lastEMIDate":"27 Sep 2023",
            "accountStatus":"BD",
            "openPTP":true,
            "brokenPTP":false,
            "allocationDate":"21 Sep 2023",
            "assetClassification-NPA":true,
            "partiallyPaid":false,
            "unpaidForThisMonth":true,
            "lastRecieptDate":"22 Apr 2023",
            "nextDueDay":"22",
            "ageing":3,
            "paymentFrequency":"Monthly",
            "disposalLossDate":"21 Jul 2023",
            "TotalOutstanding":10034.0,
            "disposalLossAmount":5000.0,
            "nachStatus":true,
            "nonStarter":false,
            "supervisorVisit":false,
            "isPresettlementApproved":true,
            "isSettlementApproved":false,
            "isCCReferred":false,
            "ccReferredDate":"29 Sep 2023",
            "30+6onBooks":false,
            "isFollowup":true,
            "forwardFlow":true,
            "rollBack":false,
            "normalised":true,
            "stabilised":true,
            "fullyPaid":true,
            "lastTwoMonthNoMovement":false,
            "lastThreeMonthNoMovement":false,
            "newAllocation":false,
            "legalInitiated":false,
            "aic":0.00
         },
         {
            "firstName":"Sachin",
            "middleName":"Saxena",
            "fatherName":"Saxena",
            "lastName":"Saxena",
            "loanAccountNumber":"LOREM123456358",
            "overdueDemand":2000.0,
            "currentDemand":1000.0,
            "riskRating":"Very High Risk",
            "dueDate":"27 Sep 2023",
            "openingDPD":"",
            "currentDPD":"",
            "badDebtDate":"27 Sep 2023",
            "lastEMIDate":"27 Sep 2023",
            "accountStatus":"DL",
            "openPTP":true,
            "brokenPTP":false,
            "allocationDate":"21 Sep 2023",
            "assetClassification-NPA":true,
            "partiallyPaid":false,
            "unpaidForThisMonth":true,
            "lastRecieptDate":"22 Apr 2023",
            "nextDueDay":"22",
            "ageing":3,
            "paymentFrequency":"Monthly",
            "disposalLossDate":"21 Jul 2023",
            "TotalOutstanding":10034.0,
            "disposalLossAmount":5000.0,
            "nachStatus":true,
            "nonStarter":false,
            "supervisorVisit":false,
            "isPresettlementApproved":true,
            "isSettlementApproved":false,
            "isCCReferred":false,
            "ccReferredDate":"29 Sep 2023",
            "30+6onBooks":false,
            "isFollowup":true,
            "forwardFlow":true,
            "rollBack":false,
            "normalised":true,
            "stabilised":true,
            "fullyPaid":true,
            "lastTwoMonthNoMovement":false,
            "lastThreeMonthNoMovement":false,
            "newAllocation":false,
            "legalInitiated":false,
            "aic":0.00
         }
      ],
      "totalCount":200
   }
}
    """;

final allocatedAccountOfflineRespMapSuccess =
    json.decode(allocatedAccountOfflineRespSuccessJsonString);

String allocatedAccountOfflineRespFailureJsonString = """
    {
  "status": "failure",
  "errorMessages": {
     "code": "0",
     "messages": ["Technical error occurred"] 
   }
    }
   """;

final allocatedAccountOfflineRespMapFailure =
    json.decode(allocatedAccountOfflineRespFailureJsonString);

String receiptNumberResJsonStringSuccess = '''
{
   "status":"success",
   "data":{
      "receiptNumbers":{
         "AUTOFIN":[
            "70002750401",
            "70002750451",
            "70002750501",
            "70002750551",
            "70002750601",
            "70002750651",
            "70002750701",
            "70002750751",
            "70002750801",
            "70002750851",
            "70002750901",
            "70002750951",
            "70002751001",
            "70002751051",
            "70002751101",
            "70002751151",
            "70002751201",
            "70002751251",
            "70002751301",
            "70002751351",
            "70002751401",
            "70002751451",
            "70002751501",
            "70002751551",
            "70002751601"
         ],
         "FINNONE":[
            "5550002752901",
            "5550002752951",
            "5550002753001",
            "5550002753051",
            "5550002753101",
            "5550002753151",
            "5550002753201",
            "5550002753251",
            "5550002753301",
            "5550002753351",
            "5550002753401",
            "5550002753451",
            "5550002753501",
            "5550002753551",
            "5550002753601",
            "5550002753651",
            "5550002753701",
            "5550002753751",
            "5550002753801",
            "5550002753851",
            "5550002753901",
            "5550002753951",
            "5550002754001",
            "5550002754051",
            "5550002754101"
         ]
      }
   },
   "errorCode":"",
   "errorResponse":null
}
''';

final receiptNumberResMapSuccess =
    json.decode(receiptNumberResJsonStringSuccess);

final receiptNumberResModelSuccess =
    ReceiptNumberResponseModel.fromJson(receiptNumberResMapSuccess);

String receiptNumberResOnlyAutoFinJsonStringSuccess = '''
{
   "status":"success",
   "data":{
      "receiptNumbers":{
         "AUTOFIN":[
            "70002750401",
            "70002750451",
            "70002750501",
            "70002750551",
            "70002750601",
            "70002750651",
            "70002750701",
            "70002750751",
            "70002750801",
            "70002750851",
            "70002750901",
            "70002750951",
            "70002751001",
            "70002751051",
            "70002751101",
            "70002751151",
            "70002751201",
            "70002751251",
            "70002751301",
            "70002751351",
            "70002751401",
            "70002751451",
            "70002751501",
            "70002751551",
            "70002751601"
         ],
         "FINNONE":[
         ]
      }
   },
   "errorCode":"",
   "errorResponse":null
}
''';

final receiptNumberResOnlyAutoFinMapSuccess =
    json.decode(receiptNumberResOnlyAutoFinJsonStringSuccess);

final receiptNumberResOnlyAutoFinModelSuccess =
    ReceiptNumberResponseModel.fromJson(receiptNumberResOnlyAutoFinMapSuccess);

String receiptNumberResOnlyFinOneJsonStringSuccess = '''
{
   "status":"success",
   "data":{
      "receiptNumbers":{
         "AUTOFIN":[
         ],
         "FINNONE":[
            "5550002752901",
            "5550002752951",
            "5550002753001",
            "5550002753051",
            "5550002753101",
            "5550002753151",
            "5550002753201",
            "5550002753251",
            "5550002753301",
            "5550002753351",
            "5550002753401",
            "5550002753451",
            "5550002753501",
            "5550002753551",
            "5550002753601",
            "5550002753651",
            "5550002753701",
            "5550002753751",
            "5550002753801",
            "5550002753851",
            "5550002753901",
            "5550002753951",
            "5550002754001",
            "5550002754051",
            "5550002754101"
         ]
      }
   },
   "errorCode":"",
   "errorResponse":null
}
''';

final receiptNumberResOnlyFinOneMapSuccess =
    json.decode(receiptNumberResOnlyFinOneJsonStringSuccess);

final receiptNumberResOnlyFinOneModelSuccess =
    ReceiptNumberResponseModel.fromJson(receiptNumberResOnlyFinOneMapSuccess);

String respFailureJsonString = """
    {
  "status": "failure",
  "errorResponse": {
     "code": "0",
     "messages": ["Technical error occurred"] 
   }
    }
   """;

final respMapFailure = json.decode(respFailureJsonString);

var paymentHistoryRespJsonStrSuccess = '''
{
  "status": "success",
  "data": [
    {
      "hpaNo": "8938530",
      "natchStatus": false,
      "paymentHistory": [
        {
          "paymentId": 690,
          "receiptNo": "61",
          "amount": 10950,
          "date": "2023-05-10 00:00:00",
          "mode": "LOCAL CHEQUE",
          "denomination": [],
          "mobileNumber": "",
          "instrumentNo": "",
          "instrumentDate": "",
          "ifscCode": "",
          "isReceiptPrintable": false,
          "transactionDetails": []
        }
      ],
      "principalPlaceForBusiness": "ANJANI SPARSH - SHOP NO.1,2 ,1069997,ABUTTING ROAD-OFF RAMDEV PARK ROAD,NEAR WOODLAND INN HOTEL,2751704165401107040,MAHARASHTRA,Thane,401107,9594950057",
      "mahindraFinanceBranchAddress": "Plot No 203, Flat no 10-2-198, 2nd Floor, Main Road,SECUNDERABAD Post office,East Marredpally Road,Opp. HDFC BANK,SECUNDERABAD,TELANGANA,Hyderabad Urban,500026,040-27806867",
      "branch": "HYDERABAD",
      "state": "TELANGANA",
      "gstinnumber": "27AAACM2931R1Z3"
    },
    {
      "hpaNo": "8938622",
      "natchStatus": false,
      "paymentHistory": [
        {
          "paymentId": 773,
          "receiptNo": "17",
          "amount": 17500,
          "date": "2023-05-06 00:00:00",
          "mode": "LOCAL CHEQUE",
          "denomination": [],
          "mobileNumber": "",
          "instrumentNo": "",
          "instrumentDate": "",
          "ifscCode": "",
          "isReceiptPrintable": false,
          "transactionDetails": []
        }
      ],
      "principalPlaceForBusiness": "ANJANI SPARSH - SHOP NO.1,2 ,1069997,ABUTTING ROAD-OFF RAMDEV PARK ROAD,NEAR WOODLAND INN HOTEL,2751704165401107040,MAHARASHTRA,Thane,401107,9594950057",
      "mahindraFinanceBranchAddress": "UPPER GROUND FLOOR ,3/8,AWAS VIKAS COLONY,NULL,NEAR NAMAN KRISHNA PEROL PUMP,09184180400041804000,UTTAR PRADESH,Mainpuri,205001,05672-234165",
      "branch": "MAINPURI",
      "state": "UTTAR PRADESH",
      "gstinnumber": "27AAACM2931R1Z3"
    },
    {
      "hpaNo": "8938760",
      "natchStatus": false,
      "paymentHistory": [
        {
          "paymentId": 891,
          "receiptNo": "95",
          "amount": 6370,
          "date": "2023-05-10 00:00:00",
          "mode": "LOCAL CHEQUE",
          "denomination": [],
          "mobileNumber": "",
          "instrumentNo": "",
          "instrumentDate": "",
          "ifscCode": "",
          "isReceiptPrintable": false,
          "transactionDetails": []
        }
      ],
      "principalPlaceForBusiness": "ANJANI SPARSH - SHOP NO.1,2 ,1069997,ABUTTING ROAD-OFF RAMDEV PARK ROAD,NEAR WOODLAND INN HOTEL,2751704165401107040,MAHARASHTRA,Thane,401107,9594950057",
      "mahindraFinanceBranchAddress": "First Floor,Building Opp. Delhi Public Sc,NULL,Muradpur,Near Delhi Public School,RAJAURI  NAC ,JAMMU AND KASHMIR,Rajauri,185131,NULL",
      "branch": "RAJOURI-J&K",
      "state": "JAMMU AND KASHMIR",
      "gstinnumber": "27AAACM2931R1Z3"
    }
  ]
}
''';
var paymentHistoryRespMapSuccess =
    json.decode(paymentHistoryRespJsonStrSuccess);

var paymentHistoryResponseModelSuccess =
    PaymentHistoryResponseModel.fromJson(paymentHistoryRespMapSuccess);
