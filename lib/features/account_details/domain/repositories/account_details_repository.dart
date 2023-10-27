import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_request_model.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';

abstract class AccountDetailsRepository {
  Future<Either<Failure, AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel});
}
