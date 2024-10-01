import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/master/master_database_connector.dart";
import "package:database/master/tables/city_district_state_master.dart";
import "package:database/master/tables/zipcode_taluk_master.dart";
import "package:fos_collection/core/utils/ticker.dart";
import "package:fos_collection/features/add_contact/verify_number/data/datasource/remote/re_generate_otp_api.dart";
import "package:fos_collection/features/add_contact/verify_number/data/datasource/remote/verify_otp_api.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/re_generate_otp_request_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/re_generate_otp_response_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_request_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_response_model.dart";
import "package:fos_collection/features/common/add_address/data/datasource/remote/add_address_api.dart";
import "package:fos_collection/features/common/add_address/data/model/add_address_req_model.dart";
import "package:fos_collection/features/common/add_address/data/model/add_address_response_model.dart";
import "package:fos_collection/features/common/contact_address/data/datasource/remote/customer_contact_details_api.dart";
import "package:fos_collection/features/common/contact_address/data/model/customer_contact_details_res_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_response_model.dart"
    as verify_model;

import "package:fos_collection/features/add_contact/verify_number/data/model/re_generate_otp_response_model.dart"
    as re_generate_otp_model;

class MockNetworkConnectivityInfoOtpNotConnected extends Mock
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

class MockTicker extends Mock implements Ticker {
  @override
  Stream<int> tick({required int ticks}) {
    return Stream.value(3);
  }
}

class MockNetworkConnectivityInfoOtp extends Mock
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

class MockVerifyOtpApiFailure extends Mock implements VerifyOtpApi {
  @override
  Future<VerifyOtpResponseModel> requestVerifyOtpCall(
      {required VerifyOtpRequestModel? verifyOtpRequestModel}) {
    final VerifyOtpResponseModel response = VerifyOtpResponseModel(
      status: "failure",
    );

    return Future.value(response);
  }
}

class MockVerifyOtpApi extends Mock implements VerifyOtpApi {
  @override
  Future<verify_model.VerifyOtpResponseModel> requestVerifyOtpCall(
      {required VerifyOtpRequestModel? verifyOtpRequestModel}) {
    final VerifyOtpResponseModel response = VerifyOtpResponseModel(
        status: "success", data: verify_model.Data(success: "true"));
    return Future.value(response);
  }
}

class MockContactDetailsApi extends Mock implements CustomerContactDetailsApi {
  @override
  Future<CustomerContactDetailsResponseModel> getCustomerContactDetails(
      {String? hpaNumber, String? type}) async {
    return CustomerContactDetailsResponseModel(status: "success");
  }
}

class MockAddAddressApi extends Mock implements AddAddressApi {
  @override
  Future<AddAddressResponseModel> addAddressForHpa(
      {required AddAddressRequestModel addAddressRequestModel}) {
    return Future.value(AddAddressResponseModel(status: "success"));
  }
}

class MockAddAddressApiFailure extends Mock implements AddAddressApi {
  @override
  Future<AddAddressResponseModel> addAddressForHpa(
      {required AddAddressRequestModel addAddressRequestModel}) {
    return Future.value(AddAddressResponseModel(status: "failure"));
  }
}

class MockRegenerateOtpApi extends Mock implements RegenerateOtpApi {
  @override
  Future<re_generate_otp_model.RegenerateOtpResponseModel>
      requestReGenerateOtpCall(
          {required RegenerateOtpRequestModel? reGenerateOtpRequestModel}) {
    return Future.value(RegenerateOtpResponseModel(
        status: "success", data: re_generate_otp_model.Data(success: "true")));
  }
}

class MockRegenerateOtpApiFailure extends Mock implements RegenerateOtpApi {
  @override
  Future<re_generate_otp_model.RegenerateOtpResponseModel>
      requestReGenerateOtpCall(
          {required RegenerateOtpRequestModel? reGenerateOtpRequestModel}) {
    return Future.value(RegenerateOtpResponseModel(
        status: "failuer", data: re_generate_otp_model.Data(success: "false")));
  }
}

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

class MockAllocatedAccountSyncDBSourceImpl extends Mock
    implements AllocatedAccountSyncDBSourceImpl {
  @override
  AllocatedAccountDB? findAllocatedAccount(String hpaNumber) {
    return AllocatedAccountDB("1234567", DateTime.now(),
        accountStatus: "SBC",
        contractStatus: "",
        repoStatus: "R",
        contactAddressDBList: [
          ContactAddressListDB(1,
              primaryBorrowerAddressType: "", addressLine1: "")
        ]);
  }
}

class MockMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {
  @override
  List<ZipCodeTalukMasterDB> queryTalukByPinCode({required String pinCode}) {
    return [
      ZipCodeTalukMasterDB(1,
          zipcode: "135002",
          talukName: "Anthiyur",
          talukCode: "123",
          cityCode: "123"),
    ];
  }

  @override
  List<ZipCodeTalukMasterDB> queryTalukaByPinCodeCityCode(
      {required String cityCode, required String pinCode}) {
    return [
      ZipCodeTalukMasterDB(1,
          zipcode: "135002",
          talukName: "Anthiyur",
          talukCode: "123",
          cityCode: "123"),
    ];
  }

  @override
  List<CityDistrictStateMasterDB> queryCityDataByCityCode(
      {required List<String> cityCodeList}) {
    return [
      CityDistrictStateMasterDB("1",
          cityCode: "079",
          cityName: "Erode",
          stateName: "Tamil Nadu",
          stateCode: "01",
          districtCode: "03",
          districtName: "Erode"),
    ];
  }
}
