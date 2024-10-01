import "dart:convert";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/add_contact/add_number/data/datasource/remote/generate_otp_api.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_request_model.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_response_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/datasource/remote/verify_otp_api.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_request_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_response_model.dart"
    as verify_model;
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

final allocatedAccountsResponse = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":"SHEKH MULTAN"},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":""}]}}''');

String primaryContact = "1233456790";
String altContact = "0913345670";
bool isContactNumberValid = true;

List<ContactNumberEntity> getContactList() {
  List<ContactNumberEntity> contactNumberListEntity = [];
  contactNumberListEntity.add(ContactNumberEntity(
      phoneNumber: primaryContact,
      type: kPrimaryNumber,
      isInvalidContactNumber: isContactNumberValid));
  contactNumberListEntity.add(ContactNumberEntity(
      phoneNumber: altContact,
      type: "Alternate contact no.",
      isInvalidContactNumber: isContactNumberValid));
  return contactNumberListEntity;
}

List<ContactNumberEntity> getContactListNotValid() {
  List<ContactNumberEntity> contactNumberListEntity = [];
  contactNumberListEntity.add(ContactNumberEntity(
      phoneNumber: primaryContact,
      type: kAlternateNumber,
      isInvalidContactNumber: isContactNumberValid));
  contactNumberListEntity.add(ContactNumberEntity(
      phoneNumber: altContact,
      type: "Alternate contact no.",
      isInvalidContactNumber: isContactNumberValid));
  return contactNumberListEntity;
}

class MockNetworkConnectivityInfoNotConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return false;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return false;
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockSuccessGenerateOtpFailure extends Mock implements GenerateOtpApi {
  @override
  Future<GenerateOtpResponseModel> requestGenerateOtpCall(
      {GenerateOtpRequestModel? generateOtpRequestModel}) async {
    final GenerateOtpResponseModel response = GenerateOtpResponseModel(
        status: "failure",
        data: Data(
          success: "false",
          statusCode: "400",
          message: "failure",
          result: Result(statusMessage: "Message"),
        ));

    return Future.value(response);
  }
}

class MockSuccessGenerateOtpApi extends Mock implements GenerateOtpApi {
  @override
  Future<GenerateOtpResponseModel> requestGenerateOtpCall(
      {GenerateOtpRequestModel? generateOtpRequestModel}) async {
    final GenerateOtpResponseModel response = GenerateOtpResponseModel(
        status: "success",
        data: Data(
          success: "true",
          statusCode: "200",
          message: "Success",
          result: Result(statusMessage: "Message"),
        ));

    return Future.value(response);
  }
}

class MockSuccessVerifyOtpApi extends Mock implements VerifyOtpApi {
  @override
  Future<verify_model.VerifyOtpResponseModel> requestVerifyOtpCall(
      {VerifyOtpRequestModel? verifyOtpRequestModel}) async {
    final verify_model.VerifyOtpResponseModel response =
        verify_model.VerifyOtpResponseModel(
            status: "success",
            data: verify_model.Data(
              success: "true",
              statusCode: "200",
              message: "Success",
              result: verify_model.Result(statusMessage: "Message"),
            ));

    return Future.value(response);
  }
}

class MockAllocatedAccountSuccessApi extends Mock
    implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    String? calendarDate,
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? filterByFE,
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? supervisorReferred,
    String? userDateId,
    bool? is3BrokenPTP,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(allocatedAccountsResponse);
    return Future.value(value);
  }
}

class MockAllocatedAccountsDbSource extends Mock
    implements AllocatedAccountsDbDataSource {
  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP}) {
    return [
      AllocatedAccountDB(
        "",
        DateTime.now(),
        paymentHistoryDataDB: PaymentHistoryDataDB("123", paymentHistory: [
          PaymentHistoryDB(ObjectId(), receiptNo: "12"),
        ]),
      ),
    ];
  }
}
