import "package:network/repository/models/result.dart";

import "../../data/model/add_address_response_model.dart";
import "../entities/pin_code_address_entity.dart";

abstract class AddAddressRepository {
  List<String> searchZipcode(String searchString);

  PinCodeAddressEnity? getAddressFromZipCode(String pinCode);

  Future<Result<AddAddressResponseModel>> addAddressForHpa(String pinCode);
}
