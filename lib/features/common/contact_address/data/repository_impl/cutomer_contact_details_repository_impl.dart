import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/customer_contact_details_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/customer_contact_details_repository.dart";
import "../datasource/remote/customer_contact_details_api.dart";
import "../model/customer_contact_details_res_model.dart";

class CustomerContactDetailsRepositoryImpl
    extends CustomerContactDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  final CustomerContactDetailsApi _customerContactDetailsApi;

  CustomerContactDetailsRepositoryImpl({
    required this.networkInfo,
    CustomerContactDetailsApi? customerContactDetailsApi,
  }) : _customerContactDetailsApi = customerContactDetailsApi ??
            CustomerContactDetailsApi(CollectionNetworkClient().dio);

  @override
  Future<Result<CustomerContactDetailsEntity>>? getCustomerContactDetails(
      String hpaNumber) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      CustomerContactDetailsResponseModel responseModel =
          await _customerContactDetailsApi.getCustomerContactDetails(
              hpaNumber: hpaNumber, type: ApiParamsConstants.address);
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapCustomerContactDetailsEntity(responseModel));
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  CustomerContactDetailsEntity mapCustomerContactDetailsEntity(
      CustomerContactDetailsResponseModel customerContactDetailsResponseModel) {
    return CustomerContactDetailsEntity(
        customerAddresses: customerContactDetailsResponseModel
            .customerContactAddressDetails?.customerAddressDetails
            ?.map((e) => CustomerAddresses(
                addressId: e.addressId,
                loanAccountNumber: e.loanAccountNumber,
                clusterId: e.clusterId,
                addressLine1: e.addressLine1,
                addressLine2: e.addressLine2,
                addressLine3: e.addressLine3,
                city: e.city,
                state: e.state,
                zipCode: e.zipCode,
                addressType: e.addressType,
                createdDt: e.createdDt,
                updateddt: e.updateddt,
                isAdressInvalid: e.isAdressInvalid))
            .toList(),
        customerContacts: customerContactDetailsResponseModel
            .customerContactAddressDetails?.customerContactDetails
            ?.map((e) => CustomerContacts(
                  contactid: e.contactid,
                  loanaccountnumber: e.loanaccountnumber,
                  clusterId: e.clusterId,
                  phoneNumber: e.phoneNumber,
                  phoneType: e.phoneType,
                  isMobileNo: e.isMobileNo,
                  isContactInvalid: e.isContactInvalid,
                  createdDt: e.createdDt,
                  updatedDt: e.updatedDt,
                ))
            .toList());
  }
}
