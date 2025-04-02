import "package:network/repository/models/result.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../data/model/add_address_response_model.dart";
import "../entities/add_address_entity.dart";
import "../entities/pin_code_address_entity.dart";

abstract class AddAddressRepository {
  List<String> searchZipcode(String searchString);

  PinCodeAddressEnity? getAddressFromZipCode(String pinCode);

  PinCodeAddressEnity? getAddressByCityCodePinCode(
      {required String cityCode, required String pinCode});

  Future<Result<AddAddressResponseModel>> addAddressForHpa(
      {required String hpaNumber,
      required String phoneNumber,
      required String addressType,
      required bool isLocateFromMap,
      required String clusterId,
      required String email,
      required AddAddressEntity addAddressEntity});

  Future<Result<AddAddressResponseModel>> addContactNumberForHpa(
      {required String hpaNumber,
      required String phoneNumber,
      required String addressType,
      required List<ContactNumberEntity> contactNumberEntity,
      required AddAddressEntity addAddressEntity,
      required bool isUnverified,
      required bool verify,
      required String contactType,
      AddContactNumberOperations? addContactNumberOperations});
}
