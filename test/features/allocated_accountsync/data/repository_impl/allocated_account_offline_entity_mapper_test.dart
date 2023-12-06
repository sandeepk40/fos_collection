import "package:test/test.dart";
import "dart:convert";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/allocated_account_offline_entity_mapper.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/allocated_account_offline_resp.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/allocated_account_offline_entity.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart";

void main() {
  String jsonString = """
    {
  "status": "success",
  "data": {
    "allocatedAccounts": [
      {
        "firstName": "Rahul",
        "middleName": "Damodar",
        "fatherName": "Damodar",
        "lastName": "Sthul",
        "loanAccountNumber": "LOREM123456354",
        "overdueDemand": 3000.0,
        "currentDemand": 1000.0,
        "riskRating": "Very Low Risk",
        "dueDate": "27 Sep 2023",
        "openingDPD": "",
        "currentDPD": "",
        "badDebtDate": "",
        "lastEMIDate": "27 Sep 2023",
        "accountStatus": "PD",
        "openPTP": true,
        "brokenPTP": false,
        "allocationDate": "21 Sep 2023",
        "assetClassification-NPA": true,
        "partiallyPaid": false,
        "unpaidForThisMonth": true,
        "lastRecieptDate": "22 Apr 2023",
        "nextDueDay": 22,
        "ageing": 3,
        "paymentFrequency": "Monthly",
        "disposalLossDate": "21 Jul 2022",
        "TotalOutstanding": 10034.0,
        "disposalLossAmount":5000.0,
        "nachStatus": true,
        "nonStarter": false,
        "supervisorVisit": false,
        "isPresettlementApproved": true,
        "isSettlementApproved": false,
        "isCCReferred": false,
        "ccReferredDate": "29 Sep 2023",
        "30+6onBooks": false,
        "isFollowup": true,
        "forwardFlow": true,
        "rollBack": false,
        "normalised": true,
        "stabilised": true,
        "fullyPaid": true,
        "lastTwoMonthNoMovement": false,
        "lastThreeMonthNoMovement": false,
	      "newAllocation": false,
	      "legalInitiated": false,
	      "afc": false	
      },
      {
        "firstName": "Rahul",
        "middleName": "Damodar",
        "fatherName": "Damodar",
        "lastName": "Sthul",
        "loanAccountNumber": "LOREM123456355",
        "overdueDemand": 3000.0,
        "currentDemand": 1000.0,
        "riskRating": "Low Risk",
        "dueDate": "27 Sep 2023",
        "openingDPD": "",
        "currentDPD": "",
        "badDebtDate": "",
        "lastEMIDate": "27 Sep 2023",
        "accountStatus": "SBC",
        "openPTP": true,
        "brokenPTP": false,
        "allocationDate": "21 Sep 2023",
        "assetClassification-NPA": true,
        "partiallyPaid": false,
        "unpaidForThisMonth": true,
        "lastRecieptDate": "22 Apr 2023",
        "nextDueDay": 22,
        "ageing": 3,
        "paymentFrequency": "Quarterly",
        "disposalLossDate": "21 Jul 2022",
        "TotalOutstanding": 10034.0,
        "disposalLossAmount":5000.0,
        "nachStatus": true,
        "nonStarter": false,
        "supervisorVisit": false,
        "isPresettlementApproved": true,
        "isSettlementApproved": false,
        "isCCReferred": false,
        "ccReferredDate": "29 Sep 2023",
        "30+6onBooks": false,
        "isFollowup": true,
        "forwardFlow": true,
        "rollBack": false,
        "normalised": true,
        "stabilised": true,
        "fullyPaid": true,
        "lastTwoMonthNoMovement": false,
        "lastThreeMonthNoMovement": false,
	      "newAllocation": false,
	      "legalInitiated": false,
	      "afc": false
      },
      {
        "firstName": "Rahul",
        "middleName": "Damodar",
        "fatherName": "Damodar",
        "lastName": "Sthul",
        "loanAccountNumber": "LOREM123456356",
        "overdueDemand": 3000.0,
        "currentDemand": 1000.0,
        "riskRating": "Medium Risk",
        "dueDate": "27 Sep 2023",
        "openingDPD": "",
        "currentDPD": "",
        "badDebtDate": "",
        "lastEMIDate": "27 Sep 2023",
        "accountStatus": "HBC",
        "openPTP": true,
        "brokenPTP": false,
        "allocationDate": "21 Sep 2023",
        "assetClassification-NPA": true,
        "partiallyPaid": false,
        "unpaidForThisMonth": true,
        "lastRecieptDate": "22 Apr 2023",
        "nextDueDay": 22,
        "ageing": 3,
        "paymentFrequency": "Half-yearly",
        "disposalLossDate": "21 Jul 2022",
        "TotalOutstanding": 10034.0,
        "disposalLossAmount":5000.0,
        "nachStatus": true,
        "nonStarter": false,
        "supervisorVisit": false,
        "isPresettlementApproved": true,
        "isSettlementApproved": false,
        "isCCReferred": true,
        "ccReferredDate": "29 Sep 2023",
        "30+6onBooks": false,
        "isFollowup": true,
        "forwardFlow": true,
        "rollBack": false,
        "normalised": true,
        "stabilised": true,
        "fullyPaid": true,
        "lastTwoMonthNoMovement": false,
        "lastThreeMonthNoMovement": false,
	      "newAllocation": false,
	      "legalInitiated": false,
	      "afc": false
      },
      {
        "firstName": "Sachin",
        "middleName": "Saxena",
        "fatherName": "Saxena",
        "lastName": "Saxena",
        "loanAccountNumber": "LOREM123456357",
        "overdueDemand": 3000.0,
        "currentDemand": 1000.0,
        "riskRating": "High Risk",
        "dueDate": "27 Sep 2023",
        "openingDPD": "",
        "currentDPD": "",
        "badDebtDate": "27 Sep 2023",
        "lastEMIDate": "27 Sep 2023",
        "accountStatus": "BD",
        "openPTP": true,
        "brokenPTP": false,
        "allocationDate": "21 Sep 2023",
        "assetClassification-NPA": true,
        "partiallyPaid": false,
        "unpaidForThisMonth": true,
        "lastRecieptDate": "22 Apr 2023",
        "nextDueDay": 22,
        "ageing": 3,
        "paymentFrequency": "Monthly",
        "disposalLossDate": "21 Jul 2023",
        "TotalOutstanding": 10034.0,
        "disposalLossAmount":5000.0,
        "nachStatus": true,
        "nonStarter": false,
        "supervisorVisit": false,
        "isPresettlementApproved": true,
        "isSettlementApproved": false,
        "isCCReferred": false,
        "ccReferredDate": "29 Sep 2023",
        "30+6onBooks": false,
        "isFollowup": true,
        "forwardFlow": true,
        "rollBack": false,
        "normalised": true,
        "stabilised": true,
        "fullyPaid": true,
        "lastTwoMonthNoMovement": false,
        "lastThreeMonthNoMovement": false,
	      "newAllocation": false,
	      "legalInitiated": false,
	      "afc": false
      },
      {
        "firstName": "Sachin",
        "middleName": "Saxena",
        "fatherName": "Saxena",
        "lastName": "Saxena",
        "loanAccountNumber": "LOREM123456358",
        "overdueDemand": 2000.0,
        "currentDemand": 1000.0,
        "riskRating": "Very High Risk",
        "dueDate": "27 Sep 2023",
        "openingDPD": "",
        "currentDPD": "",
        "badDebtDate": "27 Sep 2023",
        "lastEMIDate": "27 Sep 2023",
        "accountStatus": "DL",
        "openPTP": true,
        "brokenPTP": false,
        "allocationDate": "21 Sep 2023",
        "assetClassification-NPA": true,
        "partiallyPaid": false,
        "unpaidForThisMonth": true,
        "lastRecieptDate": "22 Apr 2023",
        "nextDueDay": 22,
        "ageing": 3,
        "paymentFrequency": "Monthly",
        "disposalLossDate": "21 Jul 2023",
        "TotalOutstanding": 10034.0,
        "disposalLossAmount":5000.0,
        "nachStatus": true,
        "nonStarter": false,
        "supervisorVisit": false,
        "isPresettlementApproved": true,
        "isSettlementApproved": false,
        "isCCReferred": false,
        "ccReferredDate": "29 Sep 2023",
        "30+6onBooks": false,
        "isFollowup": true,
        "forwardFlow": true,
        "rollBack": false,
        "normalised": true,
        "stabilised": true,
        "fullyPaid": true,
        "lastTwoMonthNoMovement": false,
        "lastThreeMonthNoMovement": false,
	      "newAllocation": false,
	      "legalInitiated": false,
	      "afc": false
      }
    ],
    "totalCount": 200
  }
}
    """;
  //TODO - Fix the test case
  // test("models mapping", () {
  //   // json string to models
  //   Map<String, dynamic> jsonMap = json.decode(jsonString);
  //
  //   AllocatedAccountOfflineResp response =
  //       AllocatedAccountOfflineResp.fromJson(jsonMap);
  //
  //   List<AllocatedAccountOfflineModel?> models =
  //       response.offlineData?.allocatedAccounts ?? [];
  //
  //   List<AllocatedAccountOfflineEntity>? entities =
  //       AllocatedAccountOfflineEntityMapper.mapToEntity(models);
  //
  //   List<AllocatedAccountDB> accountsForDb =
  //       AllocatedAccountOfflineEntityMapper.mapToDbModel(entities);
  //
  //   expect(models.length, entities?.length);
  //   expect(models.length, accountsForDb.length);
  //
  //   // models to json string
  //   expect(response.toJson()["status"], "success");
  //   expect(response.offlineData?.toJson()["totalCount"], 200);
  //   expect(
  //       response.offlineData?.allocatedAccounts?.first
  //           ?.toJson()["loanAccountNumber"],
  //       "LOREM123456354");
  // });

  String jsonStringFailure = """
    {
  "status": "failure",
  "errorMessages": {
     "code": "0",
     "messages": [] 
   }
    }
   """;

  test("models mapping: failure", () {
    // json string to models
    Map<String, dynamic> jsonMap = json.decode(jsonStringFailure);

    AllocatedAccountOfflineResp response =
        AllocatedAccountOfflineResp.fromJson(jsonMap);

    expect(response.status, "failure");
    expect(response.errorResponse?.code, "0");
    expect(response.errorResponse?.messages.length, 0);
  });
}
