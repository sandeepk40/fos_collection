import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_request_model.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';

abstract class AllocatedAccountsRepository {
  Future<Either<Failure, List<AllocatedAccountEntity>>> fetchAccountListing(
      {AllocatedAccountsReqModel? accountListingReqModel});
}
