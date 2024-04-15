import "package:network/repository/models/result.dart";
import "../entities/add_contact_api_entity.dart";

abstract class AddContactRepository {
  Future<Result<AddContactApiEntity>> requestAddContact({String? customerNumber});
}
