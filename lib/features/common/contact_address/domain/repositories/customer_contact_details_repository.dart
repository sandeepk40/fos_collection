import "package:network/repository/models/result.dart";

import "../entities/customer_contact_details_entity.dart";

abstract class CustomerContactDetailsRepository {

  Future<Result<CustomerContactDetailsEntity>>? getCustomerContactDetails(
      String hpaNumber,String type);
}
