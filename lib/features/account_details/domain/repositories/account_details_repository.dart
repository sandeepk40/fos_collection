import 'package:fos_collection/features/account_details/data/model/account_details_request_model.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:network/repository/models/result.dart';

abstract class AccountDetailsRepository {
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel});
}
