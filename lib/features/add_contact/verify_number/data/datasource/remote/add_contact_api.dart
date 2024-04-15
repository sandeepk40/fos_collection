import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/add_contact_request_model.dart";
import "../../model/add_contact_response_model.dart";


part "add_contact_api.g.dart";

@RestApi()
abstract class AddContactApi {
  factory AddContactApi(Dio dio) = _AddContactApi;
  @POST("contact/regenerateotp")
  Future<AddContactResponseModel> requestAddContactCall(
      {@Body() required AddContactRequestModel? addContactRequestModel});
}