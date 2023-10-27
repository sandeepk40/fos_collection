import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/core/network/network_info.dart';
import 'package:fos_collection/features/account_details/data/datasource/remote/account_details_datasource.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_request_model.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_response_model.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart'
    as borrower_details;
import 'package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart';

class AccountDetailsRepositoryImpl extends AccountDetailsRepository {
  final AccountDetailsDataSource accountDetailsDataSource;
  final NetworkInfo networkInfo;

  AccountDetailsRepositoryImpl({
    required this.accountDetailsDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel}) async {
    if (await networkInfo.isConnected == false) {
      return Right(getAccountDetailsOffline());
    }
    try {
      var accountDetailsData =
          await accountDetailsDataSource.fetchAccountDetails(
              accountDetailsRequestModel: accountDetailsRequestModel);
      AccountDetailsEntity accountDetailsEntity;
      accountDetailsEntity = accountDetailsData.data != null
          ? mapAccountDetailsEntity(accountDetailsData.data!)
          : AccountDetailsEntity();
      return Right(accountDetailsEntity);
    } catch (e) {
      return Left(e as Failure);
    }
  }

  AccountDetailsEntity getAccountDetailsOffline() {
    return AccountDetailsEntity(); //TODO get details from db source
  }

  mapAccountDetailsEntity(Data accountDetailsData) {
    return AccountDetailsEntity(
        customerDetailsEntity: CustomerDetailsEntity(
            photo: accountDetailsData.primaryBorrower?.photo ?? '',
            clusterId: accountDetailsData.primaryBorrower?.clusterId ?? '',
            firstName: accountDetailsData.primaryBorrower?.fatherName ?? '',
            lastName: accountDetailsData.primaryBorrower?.lastName ?? '',
            middleName: accountDetailsData.primaryBorrower?.middleName ?? ''),
        borrowerDetailsEntity: borrower_details.BorrowerDetailsEntity(
            entityType: 'Individual',
            borrowerTitle: 'Basic Profile',
            firstName: accountDetailsData.primaryBorrower?.firstName ?? '',
            middleName: accountDetailsData.primaryBorrower?.middleName ?? '',
            lastName: accountDetailsData.primaryBorrower?.lastName ?? '',
            fatherName: accountDetailsData.primaryBorrower?.fatherName ?? '',
            mobileNumber:
                accountDetailsData.primaryBorrower?.mobileNumber ?? '',
            altMobileNumber:
                accountDetailsData.primaryBorrower?.altMobileNumber ?? '',
            currentAddress: borrower_details.Address(
                addressLine1: accountDetailsData
                        .primaryBorrower?.currentAddress?.addressLine1 ??
                    '',
                addressLine2: accountDetailsData
                        .primaryBorrower?.currentAddress?.addressLine2 ??
                    '',
                city: accountDetailsData.primaryBorrower?.currentAddress?.city ??
                    '',
                state: accountDetailsData.primaryBorrower?.currentAddress?.state ??
                    ''),
            permanentAddress: borrower_details.Address(
                addressLine1:
                    accountDetailsData.primaryBorrower?.permanentAddress?.addressLine1 ?? '',
                addressLine2: accountDetailsData.primaryBorrower?.permanentAddress?.addressLine2 ?? '',
                city: accountDetailsData.primaryBorrower?.permanentAddress?.city ?? '',
                state: accountDetailsData.primaryBorrower?.permanentAddress?.state ?? ''),
            officeAddress: borrower_details.Address(addressLine1: accountDetailsData.primaryBorrower?.officeAddress?.addressLine1 ?? '', addressLine2: accountDetailsData.primaryBorrower?.officeAddress?.addressLine2 ?? '', city: accountDetailsData.primaryBorrower?.officeAddress?.city ?? '', state: accountDetailsData.primaryBorrower?.officeAddress?.state ?? ''),
            segment: accountDetailsData.primaryBorrower?.segment,
            segmentSubType: accountDetailsData.primaryBorrower?.segmentSubType),
        coBorrowerEntity: accountDetailsData.coBorrowers?.map((e) => CoBorrowerGuarantorEntity(
            title: 'CoBorrower',
            firstName: e.firstName,
            middleName: e.middleName,
            lastName: e.lastName,
            mobileNumber: e.mobileNumber,
          currentAddress: borrower_details.Address(
            addressLine1: e.currentAddress?.addressLine1,
            addressLine2: e.currentAddress?.addressLine2,
            city: e.currentAddress?.city,
            state: e.currentAddress?.state
          ),
          permanentAddress: borrower_details.Address(
              addressLine1: e.permanentAddress?.addressLine1,
              addressLine2: e.permanentAddress?.addressLine2,
              city: e.permanentAddress?.city,
              state: e.permanentAddress?.state
          )
        )).toList(),
        guarantorEntity:  accountDetailsData.coBorrowers?.map((e) => CoBorrowerGuarantorEntity(
            title: 'Guarantor',
            firstName: e.firstName,
            middleName: e.middleName,
            lastName: e.lastName,
            mobileNumber: e.mobileNumber,
            currentAddress: borrower_details.Address(
                addressLine1: e.currentAddress?.addressLine1,
                addressLine2: e.currentAddress?.addressLine2,
                city: e.currentAddress?.city,
                state: e.currentAddress?.state
            ),
            permanentAddress: borrower_details.Address(
                addressLine1: e.permanentAddress?.addressLine1,
                addressLine2: e.permanentAddress?.addressLine2,
                city: e.permanentAddress?.city,
                state: e.permanentAddress?.state
            )
        )).toList()
        //TODO: add other details
        );
  }
}
