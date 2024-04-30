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
  final AddContactApi addContactApi;

  AddContactRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo, AddContactApi? addContactApi})
      : networkInfo = networkInfo ?? NetworkConnectivityInfo(),
        addContactApi =
            addContactApi ?? AddContactApi(CollectionNetworkClient().dio);

  @override
  Future<Result<AddContactApiEntity>> requestAddContact(
      {String? customerNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final AddContactRequestModel addContactRequestModel =
          AddContactRequestModel(
              isPrimaryNumber: true,
              primaryAddress: true,
              isAddContact: true,
              city: "",
              state: "",
              zipCode: "",
              addressLine1: "",
              addressLine2: "",
              addressLine3: "",
              phoneNumber: customerNumber,
              addressType: "",
              cityCode: "",
              hpaNo: "");
      AddContactResponseModel response =
          await addContactApi.requestAddContactCall(
              addContactRequestModel: addContactRequestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          AddContactApiEntity addContactApiEntity = AddContactApiEntity();
          addContactApiEntity.message = response.data?.message ?? "";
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
