import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/master/master_database_connector.dart";
import "package:database/master/tables/city_district_state_master.dart";
import "package:database/master/tables/zipcode_taluk_master.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/common/add_address/data/datasource/remote/add_address_api.dart";
import "package:fos_collection/features/common/add_address/data/model/add_address_req_model.dart";
import "package:fos_collection/features/common/add_address/data/model/add_address_response_model.dart";
import "package:fos_collection/features/common/add_address/domain/entities/add_address_entity.dart";
import "package:fos_collection/features/common/add_address/domain/entities/add_address_enums.dart";
import "package:fos_collection/features/common/add_address/domain/entities/pin_code_address_entity.dart";
import "package:fos_collection/features/common/add_address/domain/entities/sub_address_code_value_entity.dart";
import "package:fos_collection/features/common/add_address/domain/repositories/add_address_repository.dart";
import "package:fos_collection/features/common/add_address/presentation/ui/add_address_screen_actions.dart";
import "package:fos_collection/features/common/contact_address/data/datasource/remote/customer_contact_details_api.dart";
import "package:fos_collection/features/common/contact_address/data/model/customer_contact_details_res_model.dart";
import "package:fos_collection/features/common/contact_address/domain/repositories/customer_contact_details_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

class MockAllocatedAccountSyncDBSourceImpl extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockAddAddressRepositoryLocateFromMap extends Mock
    implements AddAddressRepository {
  @override
  PinCodeAddressEnity? getAddressFromZipCode(String pinCode) {
    return PinCodeAddressEnity(
        district: "test",
        districtCode: "123",
        state: "test",
        stateCode: "123",
        cities: [
          SubAddressCodeValueEntity(
              subAddressCode: "123", subAddressValue: "YamunaNagar")
        ],
        talukas: [
          SubAddressCodeValueEntity(
              subAddressCode: "123", subAddressValue: "Jagadhri")
        ]);
  }
}

class MockAddAddressRepositoryLocateCities extends Mock
    implements AddAddressRepository {
  @override
  PinCodeAddressEnity? getAddressFromZipCode(String pinCode) {
    return PinCodeAddressEnity(
        district: "test",
        districtCode: "123",
        state: "test",
        stateCode: "123",
        cities: [
          SubAddressCodeValueEntity(
              subAddressCode: "123", subAddressValue: "YamunaNagar")
        ],
        talukas: [
          SubAddressCodeValueEntity(
              subAddressCode: "123", subAddressValue: "Jagadhri"),
          SubAddressCodeValueEntity(
              subAddressCode: "123", subAddressValue: "Jagadhri")
        ]);
  }
}

class MockAddAddressRepository extends Mock implements AddAddressRepository {
  @override
  List<String> searchZipcode(String searchString) {
    return ["135001", "135002"];
  }

  @override
  PinCodeAddressEnity? getAddressFromZipCode(String pinCode) {
    return PinCodeAddressEnity(
        district: "test", districtCode: "123", state: "test", stateCode: "123");
  }

  @override
  Future<Result<AddAddressResponseModel>> addAddressForHpa(
      {required String hpaNumber,
      required String phoneNumber,
      required String addressType,
      required String clusterId,
      required String email,
      required bool isLocateFromMap,
      required AddAddressEntity addAddressEntity}) {
    return Future.value(
        Result.success(AddAddressResponseModel(status: "success")));
  }
}

class MockCustomerContactDetailsRepository extends Mock
    implements CustomerContactDetailsRepository {}

class MockContactDetailsApi extends Mock implements CustomerContactDetailsApi {
  @override
  Future<CustomerContactDetailsResponseModel> getCustomerContactDetails(
      {String? hpaNumber, String? type}) async {
    return CustomerContactDetailsResponseModel(
        status: "success",
        customerContactAddressDetails: CustomerContactAddressDetails(
          customerAddressDetails: [CustomerAddressDetails()],
          customerContactDetails: [CustomerContactDetails()],
        ));
  }
}

class MockContactDetailFailuresApi extends Mock
    implements CustomerContactDetailsApi {
  @override
  Future<CustomerContactDetailsResponseModel> getCustomerContactDetails(
      {String? hpaNumber, String? type}) async {
    return CustomerContactDetailsResponseModel(
      status: "error",
      errorCode: "",
    );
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

class MockMasterDatabaseConnectorDataNotFound extends Mock
    implements MasterDatabaseConnector {
  @override
  List<ZipCodeTalukMasterDB> queryTalukByPinCode({required String pinCode}) {
    return [];
  }

  @override
  List<ZipCodeTalukMasterDB> queryTalukaByPinCodeCityCode(
      {required String cityCode, required String pinCode}) {
    return [];
  }

  @override
  List<CityDistrictStateMasterDB> queryCityDataByCityCode(
      {required List<String> cityCodeList}) {
    return [];
  }
}

class MockMasterDatabaseConnectorDataSingleCityMultipleTalukas extends Mock
    implements MasterDatabaseConnector {
  @override
  List<ZipCodeTalukMasterDB> queryTalukByPinCode({required String pinCode}) {
    return [
      ZipCodeTalukMasterDB(1,
          zipcode: "135002",
          talukName: "Anthiyur",
          talukCode: "123",
          cityCode: "123"),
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
          districtName: "Erode")
    ];
  }
}

class MockMasterDatabaseConnectorDataMultipleCities extends Mock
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
      CityDistrictStateMasterDB("1",
          cityCode: "079",
          cityName: "Erode",
          stateName: "Tamil Nadu",
          stateCode: "01",
          districtCode: "03",
          districtName: "Erode")
    ];
  }
}

class MockNetWorkConnectivity extends Mock implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockAddAddressScreenActions extends Mock
    implements AddAddressScreenActions {
  @override
  Future<void> showPopUpOnBackPress(BuildContext context) async {}

  @override
  Future<void> showPopUpAddressSaved(BuildContext context,
      {required bool isAddressUpdated}) async {}

  @override
  Future<void> onBackButtonTap() async {}

  @override
  Future<void> openRaiseTicketScreen() async {}

  @override
  Future<void> updateFieldValueEvent(String value, BuildContext context,
      AddAddressFields addAddressFields) async {}

  @override
  Future<void> updatePinCodeEvent(
      {required String pinCode,
      required BuildContext context,
      required bool isPinCodeSelect,
      required bool isPincodeError}) async {}

  @override
  Future<void> submitButtonClick(
      {required BuildContext context,
      required String hpaNumber,
      required String addressType,
      required String clusterId,
      required String email,
      required String phoneNumber}) async {}
}
