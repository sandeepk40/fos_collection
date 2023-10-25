import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/collection_exception.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_request_model.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';

abstract class AllocatedAccountsRepository {

  int totalAllocatedAccounts = 0;

  Future<Either<CollectionException, List<AllocatedAccountEntity>>> fetchAccountListing(
      {AllocatedAccountsReqModel? accountListingReqModel});
}
