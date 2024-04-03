import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:network/endpoints/common/error_response.dart";

void main() {
  group("AllocatedAccountRespModel Tests", () {
    test("Valid JSON Serialization", () {
      final model = AllocatedAccountRespModel(
        status: "success",
        data: AllocatedAccountDataResp(
          allocatedAccounts: [],
          totalCount: 0,
        ),
        errorCode: "",
        errorResponse: ErrorResponse("FOS21001", ["Error message"]),
      );
      final json = model.toJson();
      expect(json["status"], equals("success"));
      expect(json["data"].allocatedAccounts, equals([]));
      expect(json["data"].totalCount, equals(0));
      expect(json["errorCode"], equals(""));
      expect(json["errorResponse"], isNotNull);
    });
    test("Valid JSON Deserialization", () {
      final json = {
        "status": "success",
        "data": {"allocatedAccounts": [], "totalCount": 0},
        "errorCode": "",
        "errorResponse": null
      };
      final model = AllocatedAccountRespModel.fromJson(json);
      expect(model.status, equals("success"));
      expect(model.data!.allocatedAccounts, equals([]));
      expect(model.data!.totalCount, equals(0));
      expect(model.errorCode, equals(""));
      expect(model.errorResponse, isNull);
    });
    test("Constructor", () {
      final model = AllocatedAccountRespModel(
        status: "success",
        data: AllocatedAccountDataResp(
          allocatedAccounts: [],
          totalCount: 0,
        ),
        errorCode: "",
        errorResponse: null,
      );
      expect(model.status, equals("success"));
      expect(model.data!.allocatedAccounts, equals([]));
      expect(model.data!.totalCount, equals(0));
      expect(model.errorCode, equals(""));
      expect(model.errorResponse, isNull);
    });
  });
  group("AllocatedAccountModel Tests", () {
    test("Valid JSON Serialization", () {
      final model = AllocatedAccountModel(
        loanAccountNumber: "123456789",
        accountType: "Personal Loan",
        firstName: "John",
        middleName: "Doe",
        fatherName: "Doe Sr.",
        lastName: "Doe",
        overdueDemand: 1000.0,
        chequeReturnCharges: 50.0,
        legalCharges: 200.0,
        vehicleReleaseCharges: 150.0,
        cashHandlingCharges: 20.0,
        aic: 500.0,
        totalOutstanding: 2000.0,
        currentDemand: 800.0,
        riskRating: "High",
        openingDPD: "30+",
        isCCReferred: true,
        dueDate: "2024-04-01",
        badDebtDate: "2023-12-31",
        lastEMIDate: "2024-03-31",
        disposalLossAmount: 300.0,
        dlDate: "2024-03-15",
        currentDPD: "60+",
        accountStatus: "Active",
        disposalLossDate: "2024-03-16",
        allocatedUser: true,
        isAllocatedToMyReportee: false,
        isIndividual: true,
        isFollowup: false,
        isPTP: true,
        is3BrokenPTP: false,
        isCycleDue: true,
        entityName: "John Doe",
        clusterId: "CL001",
        contactNumberList: [
          ContactNumberListModel(
            primaryBorrowerContactNumberId: 1,
            primaryBorrowerContactNumberType: "Mobile",
            contactNumber: "1234567890",
            invalidContactNumber: false,
            isMobileNo: true,
          )
        ],
        loanAccountBranchCode: "BR001",
      );
      final json = model.toJson();
      expect(json["loanAccountNumber"], equals("123456789"));
      expect(json["accountType"], equals("Personal Loan"));
      expect(json["firstName"], equals("John"));
      expect(json["middleName"], equals("Doe"));
      expect(json["fatherName"], equals("Doe Sr."));
      expect(json["lastName"], equals("Doe"));
      expect(json["overdueDemand"], equals(1000.0));
      expect(json["chequeReturnCharges"], equals(50.0));
      expect(json["legalCharges"], equals(200.0));
      expect(json["vehicleReleaseCharges"], equals(150.0));
      expect(json["cashHandlingCharges"], equals(20.0));
      expect(json["aic"], equals(500.0));
      expect(json["totalOutstanding"], equals(2000.0));
      expect(json["currentDemand"], equals(800.0));
      expect(json["riskRating"], equals("High"));
      expect(json["openingDPD"], equals("30+"));
      expect(json["isCCReferred"], equals(true));
      expect(json["dueDate"], equals("2024-04-01"));
      expect(json["badDebtDate"], equals("2023-12-31"));
      expect(json["lastEMIDate"], equals("2024-03-31"));
      expect(json["disposalLossAmount"], equals(300.0));
      expect(json["dlDate"], equals("2024-03-15"));
      expect(json["currentDPD"], equals("60+"));
      expect(json["accountStatus"], equals("Active"));
      expect(json["disposalLossDate"], equals("2024-03-16"));
      expect(json["isAllocatedUser"], equals(true));
      expect(json["isAllocatedToMyReportee"], equals(false));
      expect(json["isIndivdual"], equals(true));
      expect(json["isFollowup"], equals(false));
      expect(json["isPTP"], equals(true));
      expect(json["is3BrokenPTP"], equals(false));
      expect(json["isCycleDue"], equals(true));
      expect(json["entityName"], equals("John Doe"));
      expect(json["clusterId"], equals("CL001"));
      expect(
          json["contactNumber"][0].primaryBorrowerContactNumberId, equals(1));
      expect(json["contactNumber"][0].primaryBorrowerContactNumberType,
          equals("Mobile"));
      expect(json["contactNumber"][0].contactNumber, equals("1234567890"));
      expect(json["contactNumber"][0].invalidContactNumber, equals(false));
      expect(json["contactNumber"][0].isMobileNo, equals(true));
      expect(json["branchCode"], equals("BR001"));
    });
    test("Valid JSON Deserialization", () {
      final json = {
        "loanAccountNumber": "123456789",
        "accountType": "Personal Loan",
        "firstName": "John",
        "middleName": "Doe",
        "fatherName": "Doe Sr.",
        "lastName": "Doe",
        "overdueDemand": 1000.0,
        "chequeReturnCharges": 50.0,
        "legalCharges": 200.0,
        "vehicleReleaseCharges": 150.0,
        "cashHandlingCharges": 20.0,
        "aic": 500,
        "totalOutstanding": 2000.0,
        "currentDemand": 800.0,
        "riskRating": "High",
        "openingDPD": "30+",
        "isCCReferred": true,
        "dueDate": "2024-04-01",
        "badDebtDate": "2023-12-31",
        "lastEMIDate": "2024-03-31",
        "disposalLossAmount": 300.0,
        "dlDate": "2024-03-15",
        "currentDPD": "60+",
        "accountStatus": "Active",
        "disposalLossDate": "2024-03-16",
        "allocatedUser": true,
        "isAllocatedToMyReportee": false,
        "isIndividual": true,
        "isFollowup": false,
        "isPTP": true,
        "is3BrokenPTP": false,
        "isCycleDue": true,
        "entityName": "John Doe",
        "clusterId": "CL001",
        "contactNumber": [
          {
            "primaryBorrowerContactNumberId": 1,
            "primaryBorrowerContactNumberType": "Mobile",
            "contactNumber": "1234567890",
            "invalidContactNumber": false,
            "isMobileNo": true
          }
        ],
        "branchCode": "BR001"
      };
      final model = AllocatedAccountModel.fromJson(json);
      expect(model.loanAccountNumber, equals("123456789"));
      expect(model.accountType, equals("Personal Loan"));
      expect(model.firstName, equals("John"));
      expect(model.middleName, equals("Doe"));
      expect(model.fatherName, equals("Doe Sr."));
      expect(model.lastName, equals("Doe"));
      expect(model.overdueDemand, equals(1000.0));
      expect(model.chequeReturnCharges, equals(50.0));
      expect(model.legalCharges, equals(200.0));
      expect(model.vehicleReleaseCharges, equals(150.0));
      expect(model.cashHandlingCharges, equals(20.0));
      expect(model.aic, equals(500.0));
      expect(model.totalOutstanding, equals(2000.0));
      expect(model.currentDemand, equals(800.0));
      expect(model.riskRating, equals("High"));
      expect(model.openingDPD, equals("30+"));
      expect(model.isCCReferred, equals(true));
      expect(model.dueDate, equals("2024-04-01"));
      expect(model.badDebtDate, equals("2023-12-31"));
      expect(model.lastEMIDate, equals("2024-03-31"));
      expect(model.disposalLossAmount, equals(300.0));
      expect(model.dlDate, equals("2024-03-15"));
      expect(model.currentDPD, equals("60+"));
      expect(model.accountStatus, equals("Active"));
      expect(model.disposalLossDate, equals("2024-03-16"));
      expect(model.allocatedUser, equals(false));
      expect(model.isAllocatedToMyReportee, equals(false));
      expect(model.isIndividual, equals(true));
      expect(model.isFollowup, equals(false));
      expect(model.isPTP, equals(true));
      expect(model.is3BrokenPTP, equals(false));
      expect(model.isCycleDue, equals(true));
      expect(model.entityName, equals("John Doe"));
      expect(model.clusterId, equals("CL001"));
      expect(model.contactNumberList![0].primaryBorrowerContactNumberId,
          equals(1));
      expect(model.contactNumberList![0].primaryBorrowerContactNumberType,
          equals("Mobile"));
      expect(model.contactNumberList![0].contactNumber, equals("1234567890"));
      expect(model.contactNumberList![0].invalidContactNumber, equals(false));
      expect(model.contactNumberList![0].isMobileNo, equals(true));
      expect(model.loanAccountBranchCode, equals("BR001"));
    });
    test("Constructor", () {
      final model = AllocatedAccountModel(
        loanAccountNumber: "123456789",
        accountType: "Personal Loan",
        firstName: "John",
        middleName: "Doe",
        fatherName: "Doe Sr.",
        lastName: "Doe",
        overdueDemand: 1000.0,
        chequeReturnCharges: 50.0,
        legalCharges: 200.0,
        vehicleReleaseCharges: 150.0,
        cashHandlingCharges: 20.0,
        aic: 500.0,
        totalOutstanding: 2000.0,
        currentDemand: 800.0,
        riskRating: "High",
        openingDPD: "30+",
        isCCReferred: true,
        dueDate: "2024-04-01",
        badDebtDate: "2023-12-31",
        lastEMIDate: "2024-03-31",
        disposalLossAmount: 300.0,
        dlDate: "2024-03-15",
        currentDPD: "60+",
        accountStatus: "Active",
        disposalLossDate: "2024-03-16",
        allocatedUser: true,
        isAllocatedToMyReportee: false,
        isIndividual: true,
        isFollowup: false,
        isPTP: true,
        is3BrokenPTP: false,
        isCycleDue: true,
        entityName: "John Doe",
        clusterId: "CL001",
        contactNumberList: [
          ContactNumberListModel(
            primaryBorrowerContactNumberId: 1,
            primaryBorrowerContactNumberType: "Mobile",
            contactNumber: "1234567890",
            invalidContactNumber: false,
            isMobileNo: true,
          )
        ],
        loanAccountBranchCode: "BR001",
      );
      expect(model.loanAccountNumber, equals("123456789"));
      expect(model.accountType, equals("Personal Loan"));
      expect(model.firstName, equals("John"));
      expect(model.middleName, equals("Doe"));
      expect(model.fatherName, equals("Doe Sr."));
      expect(model.lastName, equals("Doe"));
      expect(model.overdueDemand, equals(1000.0));
      expect(model.chequeReturnCharges, equals(50.0));
      expect(model.legalCharges, equals(200.0));
      expect(model.vehicleReleaseCharges, equals(150.0));
      expect(model.cashHandlingCharges, equals(20.0));
      expect(model.aic, equals(500.0));
      expect(model.totalOutstanding, equals(2000.0));
      expect(model.currentDemand, equals(800.0));
      expect(model.riskRating, equals("High"));
      expect(model.openingDPD, equals("30+"));
      expect(model.isCCReferred, equals(true));
      expect(model.dueDate, equals("2024-04-01"));
      expect(model.badDebtDate, equals("2023-12-31"));
      expect(model.lastEMIDate, equals("2024-03-31"));
      expect(model.disposalLossAmount, equals(300.0));
      expect(model.dlDate, equals("2024-03-15"));
      expect(model.currentDPD, equals("60+"));
      expect(model.accountStatus, equals("Active"));
      expect(model.disposalLossDate, equals("2024-03-16"));
      expect(model.allocatedUser, equals(true));
      expect(model.isAllocatedToMyReportee, equals(false));
      expect(model.isIndividual, equals(true));
      expect(model.isFollowup, equals(false));
      expect(model.isPTP, equals(true));
      expect(model.is3BrokenPTP, equals(false));
      expect(model.isCycleDue, equals(true));
      expect(model.entityName, equals("John Doe"));
      expect(model.clusterId, equals("CL001"));
      expect(model.contactNumberList![0].primaryBorrowerContactNumberId,
          equals(1));
      expect(model.contactNumberList![0].primaryBorrowerContactNumberType,
          equals("Mobile"));
      expect(model.contactNumberList![0].contactNumber, equals("1234567890"));
      expect(model.contactNumberList![0].invalidContactNumber, equals(false));
      expect(model.contactNumberList![0].isMobileNo, equals(true));
      expect(model.loanAccountBranchCode, equals("BR001"));
    });
    test("AllocatedAccountDataResp toJson", () {
      final model = AllocatedAccountDataResp(
        allocatedAccounts: [],
        totalCount: 0,
      );
      final json = model.toJson();
      expect(json["allocatedAccounts"], equals([]));
      expect(json["totalCount"], equals(0));
    });
    test("ContactNumberListModel toJson", () {
      final model = ContactNumberListModel(
        primaryBorrowerContactNumberId: 1,
        primaryBorrowerContactNumberType: "Mobile",
        contactNumber: "1234567890",
        invalidContactNumber: false,
        isMobileNo: true,
      );
      final json = model.toJson();
      expect(json["primaryBorrowerContactNumberId"], equals(1));
      expect(json["primaryBorrowerContactNumberType"], equals("Mobile"));
      expect(json["contactNumber"], equals("1234567890"));
      expect(json["invalidContactNumber"], equals(false));
      expect(json["isMobileNo"], equals(true));
    });
  });
}
