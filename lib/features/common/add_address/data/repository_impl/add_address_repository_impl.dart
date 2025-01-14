import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/city_district_state_master.dart";
import "package:database/master/tables/zipcode_taluk_master.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../contact_address/data/datasource/remote/customer_contact_details_api.dart";
import "../../../contact_address/data/repository_impl/cutomer_contact_details_repository_impl.dart";
import "../../../contact_address/domain/entities/customer_contact_details_entity.dart";
import "../../../contact_address/domain/repositories/customer_contact_details_repository.dart";
import "../../domain/entities/add_address_entity.dart";
import "../../domain/entities/pin_code_address_entity.dart";
import "../../domain/entities/sub_address_code_value_entity.dart";
import "../../domain/repositories/add_address_repository.dart";
import "../datasource/remote/add_address_api.dart";
import "../model/add_address_req_model.dart";
import "../model/add_address_response_model.dart";

class AddAddressRepositoryImpl extends AddAddressRepository {
  final NetworkConnectivityInfo networkInfo;
  final AddAddressApi _addAddressApi;
  final CustomerContactDetailsRepository _customerContactDetailsRepository;
  final MasterDatabaseConnector _masterDatabaseConnector;
  final AllocatedAccountSyncDBSource _allocatedAccountSyncDBSource;

  AddAddressRepositoryImpl(
      {required this.networkInfo,
      AddAddressApi? addAddressApi,
      MasterDatabaseConnector? masterDatabaseConnector,
      CustomerContactDetailsRepository? customerContactDetailsRepository,
      AllocatedAccountSyncDBSource? allocatedAccountSyncDBSource})
      : _masterDatabaseConnector = masterDatabaseConnector ??
            MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion),
        _addAddressApi =
            addAddressApi ?? AddAddressApi(CollectionNetworkClient().dio),
        _allocatedAccountSyncDBSource = allocatedAccountSyncDBSource ??
            AllocatedAccountSyncDBSourceImpl(
                buildNumber: databaseSchemaVersion),
        _customerContactDetailsRepository = customerContactDetailsRepository ??
            CustomerContactDetailsRepositoryImpl(
                networkInfo: networkInfo,
                customerContactDetailsApi:
                    CustomerContactDetailsApi(CollectionNetworkClient().dio));

  @override
  List<String> searchZipcode(String searchString) {
    try {
      return _masterDatabaseConnector.queryPinCodeInMaster(
          searchString: searchString);
    } catch (e) {
      return [];
    }
  }

  List<SubAddressCodeValueEntity> getCitiesDetails(List<String> listCityCodes) {
    List<SubAddressCodeValueEntity> cities = [];
    for (String cityCode in listCityCodes) {
      List<CityDistrictStateMasterDB> cityDistrictMasterDb =
          _masterDatabaseConnector
              .queryCityDataByCityCode(cityCodeList: [cityCode]);
      SubAddressCodeValueEntity subAddressCodeValueEntity =
          SubAddressCodeValueEntity(
              subAddressCode: cityDistrictMasterDb.first.cityCode ?? "",
              subAddressValue: cityDistrictMasterDb.first.cityName ?? "");
      cities.add(subAddressCodeValueEntity);
    }
    return cities;
  }

  List<SubAddressCodeValueEntity> getTalukasByCityCodeZipCode(
      {required String cityCode, required String zipCode}) {
    List<SubAddressCodeValueEntity> talukas = [];
    List<ZipCodeTalukMasterDB> zipCodeTalukMasterDB = _masterDatabaseConnector
        .queryTalukaByPinCodeCityCode(cityCode: cityCode, pinCode: zipCode);
    for (ZipCodeTalukMasterDB zipCodeTalukMasterDB in zipCodeTalukMasterDB) {
      SubAddressCodeValueEntity subAddressCodeValueEntity =
          SubAddressCodeValueEntity(
              subAddressCode: zipCodeTalukMasterDB.talukCode ?? "",
              subAddressValue: zipCodeTalukMasterDB.talukName ?? "");
      talukas.add(subAddressCodeValueEntity);
    }
    return talukas;
  }

  @override
  PinCodeAddressEnity? getAddressByCityCodePinCode(
      {required String cityCode, required String pinCode}) {
    List<SubAddressCodeValueEntity> talukas =
        getTalukasByCityCodeZipCode(cityCode: cityCode, zipCode: pinCode);

    List<CityDistrictStateMasterDB> cityDistrictMasterDb =
        _masterDatabaseConnector
            .queryCityDataByCityCode(cityCodeList: [cityCode]);

    String districtName = cityDistrictMasterDb.first.districtName ?? "";
    String districtCode = cityDistrictMasterDb.first.districtCode ?? "";
    String stateName = cityDistrictMasterDb.first.stateName ?? "";
    String stateCode = cityDistrictMasterDb.first.stateCode ?? "";

    PinCodeAddressEnity pinCodeAddressEnity = PinCodeAddressEnity(
      talukas: talukas,
      district: districtName,
      districtCode: districtCode,
      stateCode: stateCode,
      state: stateName,
    );

    return pinCodeAddressEnity;
  }

  @override
  PinCodeAddressEnity? getAddressFromZipCode(String pinCode) {
    try {
      List<ZipCodeTalukMasterDB> zipCodeMasterDb =
          _masterDatabaseConnector.queryTalukByPinCode(pinCode: pinCode);

      List<String> listCityCodes = [];
      for (ZipCodeTalukMasterDB zipCodeMasterDb in zipCodeMasterDb) {
        String cityCode = zipCodeMasterDb.cityCode ?? "";
        listCityCodes.add(cityCode);
        listCityCodes = listCityCodes.toSet().toList();
      }

      List<SubAddressCodeValueEntity> cities = getCitiesDetails(listCityCodes);

      List<SubAddressCodeValueEntity> talukas = getTalukasByCityCodeZipCode(
          cityCode: listCityCodes.first, zipCode: pinCode);

      List<CityDistrictStateMasterDB> cityDistrictMasterDb =
          _masterDatabaseConnector
              .queryCityDataByCityCode(cityCodeList: [listCityCodes.first]);

      String districtName = cityDistrictMasterDb.first.districtName ?? "";
      String districtCode = cityDistrictMasterDb.first.districtCode ?? "";
      String stateName = cityDistrictMasterDb.first.stateName ?? "";
      String stateCode = cityDistrictMasterDb.first.stateCode ?? "";

      PinCodeAddressEnity pinCodeAddressEnity = PinCodeAddressEnity(
        cities: cities,
        talukas: talukas,
        district: districtName,
        districtCode: districtCode,
        stateCode: stateCode,
        state: stateName,
      );

      return pinCodeAddressEnity;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Result<AddAddressResponseModel>> addContactNumberForHpa({
    required String hpaNumber,
    required String phoneNumber,
    required List<ContactNumberEntity> contactNumberEntity,
    required String addressType,
    required AddAddressEntity addAddressEntity,
    required bool isUnverified,
    required bool verify,
  }) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      String contactTypeNotAdded =
          CommonUtils.getContactTypeNotAdded(contactNumberEntity);
      AddAddressRequestModel addAddressRequestModel = AddAddressRequestModel(
        isPrimaryNumber: true,
        isPrimaryAddress: false,
        isAddContact: true,
        city: addAddressEntity.cityVillage,
        state: addAddressEntity.state,
        contactType: isUnverified ? "Mobile number" : contactTypeNotAdded,
        addressType: addressType,
        zipCode: addAddressEntity.pincode,
        addressLine1: addAddressEntity.addressLine1,
        addressLine2: addAddressEntity.addressLine2,
        addressLine3: addAddressEntity.addressLine3,
        taluka: addAddressEntity.taluka,
        phoneNumber: phoneNumber,
        cityCode: addAddressEntity.cityVillageCode,
        hpaNo: hpaNumber,
        isUnverified: isUnverified,
        verify: verify,
      );
      AddAddressResponseModel responseModel = await _addAddressApi
          .addAddressForHpa(addAddressRequestModel: addAddressRequestModel);
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          Result<CustomerContactDetailsEntity>? customerContactDetailsResult =
              await _customerContactDetailsRepository.getCustomerContactDetails(
                  hpaNumber, ApiParamsConstants.contact);
          if (customerContactDetailsResult
              is Success<CustomerContactDetailsEntity>) {
            if (customerContactDetailsResult.data.customerContacts != null &&
                customerContactDetailsResult
                    .data.customerContacts!.isNotEmpty) {
              final existingContactIds = await _allocatedAccountSyncDBSource
                  .getContactNumber(hpaNumber: hpaNumber);

              // CustomerContacts customerContacts =
              //     customerContactDetailsResult.data.customerContacts!.first;
              // contactNumberEntity.add(ContactNumberEntity(
              //   phoneNumber: customerContacts.phoneNumber,
              //   type: customerContacts.phoneType,
              //   isInvalidContactNumber: false,
              //   isMobileNo: true,
              //   id: customerContacts.contactid,
              //   contactIndex: contactNumberEntity.length,
              //   isUnverified: customerContacts.isUnverified,
              // ));
              // ContactNumberListDB contactNumberListDB = ContactNumberListDB(
              //   ObjectId(),
              //   primaryBorrowerContactNumberId: customerContacts.contactid,
              //   primaryBorrowerContactNumberType: customerContacts.phoneType,
              //   contactNumber: customerContacts.phoneNumber,
              //   invalidContactNumber: false,
              //   isMobileNo: true,
              //   isUnverified: customerContacts.isUnverified,
              // );
              // await _allocatedAccountSyncDBSource.addContactNumber(
              //     hpaNumber: hpaNumber,
              //     contactNumberListDB: contactNumberListDB);

              // for (var customerContact
              //     in customerContactDetailsResult.data.customerContacts!) {
              //   if (existingContactIds.contains(customerContact.contactid)) {
              //     continue;
              //   }
              //   contactNumberEntity.add(ContactNumberEntity(
              //     phoneNumber: customerContact.phoneNumber,
              //     type: customerContact.phoneType,
              //     isInvalidContactNumber: false,
              //     isMobileNo: true,
              //     id: customerContact.contactid,
              //     contactIndex: contactNumberEntity.length,
              //     isUnverified: customerContact.isUnverified,
              //   ));
              //   ContactNumberListDB contactNumberListDB = ContactNumberListDB(
              //     ObjectId(),
              //     primaryBorrowerContactNumberId: customerContact.contactid,
              //     primaryBorrowerContactNumberType: customerContact.phoneType,
              //     contactNumber: customerContact.phoneNumber,
              //     invalidContactNumber: false,
              //     isMobileNo: true,
              //     isUnverified: customerContact.isUnverified,
              //   );
              //   await _allocatedAccountSyncDBSource.addContactNumber(
              //       hpaNumber: hpaNumber,
              //       contactNumberListDB: contactNumberListDB);
              // }

              for (var customerContact
                  in customerContactDetailsResult.data.customerContacts!) {
                final existingContact =
                    existingContactIds.contains(customerContact.contactid);
                if (existingContact) {
                  // Update the existing contact details in Realm
                  ContactNumberListDB? existingContactNumber =
                      await _allocatedAccountSyncDBSource.getContactNumberById(
                          hpaNumber: hpaNumber,
                          contactId: customerContact.contactid!);

                  // Check if the details have changed
                  if (existingContactNumber?.isUnverified !=
                          customerContact.isUnverified ||
                      existingContactNumber?.contactNumber !=
                          customerContact.phoneNumber ||
                      existingContactNumber?.primaryBorrowerContactNumberType !=
                          customerContact.phoneType) {
                    // Update the local database entry
                    await _allocatedAccountSyncDBSource.updateContactNumber(
                      hpaNumber: hpaNumber,
                      contactNumberId: customerContact.contactid!,
                      updatedContact: ContactNumberListDB(
                        existingContactNumber!.id, // Keep the existing ObjectId
                        primaryBorrowerContactNumberId:
                            customerContact.contactid,
                        primaryBorrowerContactNumberType:
                            customerContact.phoneType,
                        contactNumber: customerContact.phoneNumber,
                        invalidContactNumber: false,
                        isMobileNo: true,
                        isUnverified: customerContact.isUnverified,
                      ),
                    );

                    // Update ContactNumberEntity in memory
                    final index = contactNumberEntity.indexWhere(
                        (entity) => entity.id == customerContact.contactid);
                    if (index != -1) {
                      contactNumberEntity[index] = ContactNumberEntity(
                        phoneNumber: customerContact.phoneNumber,
                        type: customerContact.phoneType,
                        isInvalidContactNumber: false,
                        isMobileNo: true,
                        id: customerContact.contactid,
                        contactIndex: index,
                        isUnverified: customerContact.isUnverified,
                      );
                    }
                  }
                } else {
                  // Add new contact
                  contactNumberEntity.add(ContactNumberEntity(
                    phoneNumber: customerContact.phoneNumber,
                    type: customerContact.phoneType,
                    isInvalidContactNumber: false,
                    isMobileNo: true,
                    id: customerContact.contactid,
                    contactIndex: contactNumberEntity.length,
                    isUnverified: customerContact.isUnverified,
                  ));

                  ContactNumberListDB contactNumberListDB = ContactNumberListDB(
                    ObjectId(),
                    primaryBorrowerContactNumberId: customerContact.contactid,
                    primaryBorrowerContactNumberType: customerContact.phoneType,
                    contactNumber: customerContact.phoneNumber,
                    invalidContactNumber: false,
                    isMobileNo: true,
                    isUnverified: customerContact.isUnverified,
                  );

                  await _allocatedAccountSyncDBSource.addContactNumber(
                      hpaNumber: hpaNumber,
                      contactNumberListDB: contactNumberListDB);
                }
              }
            }
            return Result.success(responseModel);
          } else if (customerContactDetailsResult is Fail) {
            return Result.failure(responseModel.errorResponse);
          } else {
            return Result.failure(responseModel.errorResponse);
          }
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<AddAddressResponseModel>> addAddressForHpa(
      {required String hpaNumber,
      required String phoneNumber,
      required String addressType,
      required bool isLocateFromMap,
      required String clusterId,
      required String email,
      required AddAddressEntity addAddressEntity}) async {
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
          latitude:
              isLocateFromMap ? addAddressEntity.latitiude.toString() : "",
          longitude:
              isLocateFromMap ? addAddressEntity.longitude.toString() : "",
          addressType: addressType,
          zipCode: addAddressEntity.pincode,
          addressLine1: addAddressEntity.addressLine1,
          addressLine2: addAddressEntity.addressLine2,
          addressLine3: addAddressEntity.addressLine3,
          taluka: addAddressEntity.taluka,
          phoneNumber: phoneNumber,
          cityCode: addAddressEntity.cityVillageCode,
          hpaNo: hpaNumber,
          clusterId: clusterId,
          email: email);
      AddAddressResponseModel responseModel = await _addAddressApi
          .addAddressForHpa(addAddressRequestModel: addAddressRequestModel);
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          Result<CustomerContactDetailsEntity>? customerContactDetailsResult =
              await _customerContactDetailsRepository.getCustomerContactDetails(
                  hpaNumber, ApiParamsConstants.address);
          if (customerContactDetailsResult
              is Success<CustomerContactDetailsEntity>) {
            List<ContactAddressListDB> contactAddressListDB =
                customerContactDetailsResult.data.customerAddresses
                        ?.map((e) => ContactAddressListDB((e.addressId ?? 0),
                            primaryBorrowerAddressType: e.addressType,
                            addressLine1: e.addressLine1,
                            addressLine2: e.addressLine2,
                            addressLine3: e.addressLine3,
                            state: e.state,
                            city: e.city,
                            zipCode: e.zipCode))
                        .toList() ??
                    [];
            await _allocatedAccountSyncDBSource.addAddressAllocatedAccount(
                hpaNumber: hpaNumber,
                contactAddressListDB: contactAddressListDB);
            return Result.success(responseModel);
          } else if (customerContactDetailsResult is Fail) {
            return Result.failure(responseModel.errorResponse);
          } else {
            return Result.failure(responseModel.errorResponse);
          }
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
