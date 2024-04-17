import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/city_district_state_master.dart";
import "package:database/master/tables/zipcode_taluk_master.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/add_address_entity.dart";
import "../../domain/entities/pin_code_address_entity.dart";
import "../../domain/repositories/add_address_repository.dart";
import "../datasource/remote/add_address_api.dart";
import "../model/add_address_req_model.dart";
import "../model/add_address_response_model.dart";

class AddAddressRepositoryImpl extends AddAddressRepository {
  final NetworkConnectivityInfo networkInfo;
  late AddAddressApi _addAddressApi;
  late MasterDatabaseConnector _masterDatabaseConnector;
  late AllocatedAccountSyncDBSource _allocatedAccountSyncDBSource;

  AddAddressRepositoryImpl(
      {required this.networkInfo,
      AddAddressApi? addAddressApi,
      MasterDatabaseConnector? masterDatabaseConnector,
      AllocatedAccountSyncDBSource? allocatedAccountSyncDBSource}) {
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
    _addAddressApi =
        addAddressApi ?? AddAddressApi(CollectionNetworkClient().dio);
    _allocatedAccountSyncDBSource = allocatedAccountSyncDBSource ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  List<String> searchZipcode(String searchString) {
    try {
      return _masterDatabaseConnector.queryPinCodeInMaster(
          searchString: searchString);
    } catch (e) {
      return [];
    }
  }

  @override
  PinCodeAddressEnity? getAddressFromZipCode(String pinCode) {
    try {
      List<ZipCodeTalukMasterDB> zipCodeMasterDb =
          _masterDatabaseConnector.queryTalukByPinCode(pinCode: pinCode);
      String cityCode = zipCodeMasterDb.first.cityCode ?? "";
      String talukaCode = zipCodeMasterDb.first.talukCode ?? "";
      String talukaName = zipCodeMasterDb.first.talukName ?? "";
      List<CityDistrictStateMasterDB> cityDistrictMasterDb =
          _masterDatabaseConnector
              .queryCityDataByCityCode(cityCodeList: [cityCode]);
      String cityName = cityDistrictMasterDb.first.cityName ?? "";
      String districtName = cityDistrictMasterDb.first.districtName ?? "";
      String districtCode = cityDistrictMasterDb.first.districtCode ?? "";
      String stateName = cityDistrictMasterDb.first.stateName ?? "";
      String stateCode = cityDistrictMasterDb.first.stateCode ?? "";
      PinCodeAddressEnity pinCodeAddressEnity = PinCodeAddressEnity(
        cityVillage: cityName,
        cityVillageCode: cityCode,
        taluka: talukaName,
        talukaCode: talukaCode,
        district: districtName,
        districtCode: districtCode,
        state: stateName,
        stateCode: stateCode,
      );
      return pinCodeAddressEnity;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Result<AddAddressResponseModel>> addAddressForHpa(String hpaNumber,
      String phoneNumber, AddAddressEntity addAddressEntity) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      AddAddressRequestModel addAddressRequestModel = AddAddressRequestModel(
          isPrimaryNumber: true,
          isPrimaryAddress: false,
          isAddContact: false,
          city: addAddressEntity.cityVillage,
          state: addAddressEntity.state,
          zipCode: addAddressEntity.pincode,
          addressLine1: addAddressEntity.addressLine1,
          addressLine2: addAddressEntity.addressLine2,
          addressLine3: addAddressEntity.addressLine3,
          phoneNumber: phoneNumber,
          cityCode: addAddressEntity.cityVillageCode,
          hpaNo: hpaNumber);
      // AddAddressResponseModel responseModel = await _addAddressApi
      //     .addAddressForHpa(addAddressRequestModel: addAddressRequestModel);
      AddAddressResponseModel responseModel = AddAddressResponseModel(status: "success");
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          AllocatedAccountDB? allocatedAccountDB =
              _allocatedAccountSyncDBSource.findAllocatedAccount(hpaNumber);
          if (allocatedAccountDB != null) {
            //TODO: We need to work on that after getting primaryBorrowerAddressId and primaryBorrowerAddressType paramters from the api
            ContactAddressListDB contactNumberListDB = ContactAddressListDB(
                DateTime.now().millisecond,
                primaryBorrowerAddressType: kCurrentAddressType,
                city: addAddressEntity.cityVillage,
                state: addAddressEntity.state,
                addressLine1: addAddressEntity.addressLine1,
                addressLine2: addAddressEntity.addressLine2,
                addressLine3: addAddressEntity.addressLine3);
            await _allocatedAccountSyncDBSource.addAddressAllocatedAccount(
                allocatedAccountDB: allocatedAccountDB,
                contactAddressListDB: contactNumberListDB);
          }
          return Result.success(responseModel);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
