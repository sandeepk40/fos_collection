import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/add_contact_api_entity.dart";
import "../../domain/repositories/add_contact_repository.dart";
import "../datasource/remote/add_contact_api.dart";
import "package:network/repository/models/result.dart";
import "../model/add_contact_request_model.dart";
import "../model/add_contact_response_model.dart" hide Result;

class AddContactRepositoryImpl extends AddContactRepository {
  final NetworkConnectivityInfo networkInfo;
  late AddContactApi addContactApi;

  AddContactRepositoryImpl(
      {required this.networkInfo, required AddContactApi? addContactApi}) {
    this.addContactApi =
        addContactApi ?? AddContactApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<AddContactApiEntity>> requestAddContact(
      {String? customerNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final AddContactRequestModel addContactRequestModel =
          AddContactRequestModel(
              isAddContact: false,
              isPrimaryNumber: false,
              phoneType: "",
              contactType: "",
              phoneNumber: "",
              alternateCount: 1,
              isPrimaryAddress: false,
              cifNumber: "",
              accountDetailId: 1,
              cityId: 1,
              city: "",
              countryId: 1,
              country: "",
              source: "",
              stateId: 1,
              state: "",
              zipCode: "",
              addressLine1: "",
              addressLine2: "",
              addressLine3: "",
              addressType: "");
      AddContactResponseModel response =
          await addContactApi.requestAddContactCall(
              addContactRequestModel: addContactRequestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          AddContactApiEntity addContactApiEntity = AddContactApiEntity();
          addContactApiEntity.message = response.data.message;
          return Result.success(addContactApiEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              response.errorResponse?.code ?? "",
              response.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
