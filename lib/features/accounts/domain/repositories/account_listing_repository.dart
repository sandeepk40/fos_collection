import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/features/accounts/data/model/account_listing_request_model.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';

abstract class AccountListingRepository {
  Future<Either<Failure, List<AccountListingEntity>>> fetchAccountListing(
      {AccountListingReqModel? accountListingReqModel});
}
