import 'package:fos_collection/core/network/network_info.dart';
import 'package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart';
import 'package:fos_collection/features/account_details/data/datasource/remote/account_details_datasource.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_request_model.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_response_model.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart'
    as borrower_details;
import 'package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/repository/models/result.dart';

class AccountDetailsRepositoryImpl extends AccountDetailsRepository {
  final AccountDetailsDataSource accountDetailsDataSource;
  final NetworkInfo networkInfo;
  late final AccountDetailsApi _accountDetailsApi;

  AccountDetailsRepositoryImpl(
      {required this.networkInfo,
      required this.accountDetailsDataSource,
      AccountDetailsApi? accountDetailsApi}) {
    _accountDetailsApi = AccountDetailsApi(DioClient().dio);
    //_accountDetailsApi = AccountDetailsApi(DioHelper.getDioClient());
  }

  @override
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel}) async {
    if (await networkInfo.isConnected == false) {
      return Result.success(getAccountDetailsOffline(
          accountDetailsRequestModel: accountDetailsRequestModel));
    }
    AccountDetailsResponseModel response =
        await _accountDetailsApi.fetchAllocatedAccounts();
    switch (checkResponseStatus(response.status.toLowerCase())) {
      case APIStatus.success:
        return Result.success(mapAccountDetailsEntity(response.data));
      case APIStatus.failure:
        return Result.failure(response.errorResponse);
    }
  }

  AccountDetailsEntity getAccountDetailsOffline(
      {AccountDetailsRequestModel? accountDetailsRequestModel}) {
    return AccountDetailsEntity(
        isOffline: true,
        customerDetailsEntity:
            CustomerDetailsEntity()); //TODO get details from db source
  }

  mapAccountDetailsEntity(AccountDetailsData accountDetailsData) {
    return AccountDetailsEntity(
        isOffline: false,
        customerDetailsEntity: CustomerDetailsEntity(
            photo: accountDetailsData.primaryBorrower?.photo ?? '',
            clusterId: accountDetailsData.primaryBorrower?.clusterId ?? '',
            firstName: accountDetailsData.primaryBorrower?.fatherName ?? '',
            lastName: accountDetailsData.primaryBorrower?.lastName ?? '',
            middleName: accountDetailsData.primaryBorrower?.middleName ?? ''),
        borrowerDetailsEntity: borrower_details.BorrowerDetailsEntity(
            isIndividual: true, //TODO: change it with api response field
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
                addressLine1: accountDetailsData
                        .primaryBorrower?.permanentAddress?.addressLine1 ??
                    '',
                addressLine2:
                    accountDetailsData.primaryBorrower?.permanentAddress?.addressLine2 ?? '',
                city: accountDetailsData.primaryBorrower?.permanentAddress?.city ?? '',
                state: accountDetailsData.primaryBorrower?.permanentAddress?.state ?? ''),
            officeAddress: borrower_details.Address(addressLine1: accountDetailsData.primaryBorrower?.officeAddress?.addressLine1 ?? '', addressLine2: accountDetailsData.primaryBorrower?.officeAddress?.addressLine2 ?? '', city: accountDetailsData.primaryBorrower?.officeAddress?.city ?? '', state: accountDetailsData.primaryBorrower?.officeAddress?.state ?? ''),
            segment: accountDetailsData.primaryBorrower?.segment,
            segmentSubType: accountDetailsData.primaryBorrower?.segmentSubType),
        coBorrowerEntity: accountDetailsData.coBorrowers?.map((e) => CoBorrowerGuarantorEntity(title: 'CoBorrower', firstName: e.firstName, middleName: e.middleName, lastName: e.lastName, mobileNumber: e.mobileNumber, currentAddress: borrower_details.Address(addressLine1: e.currentAddress?.addressLine1, addressLine2: e.currentAddress?.addressLine2, city: e.currentAddress?.city, state: e.currentAddress?.state), permanentAddress: borrower_details.Address(addressLine1: e.permanentAddress?.addressLine1, addressLine2: e.permanentAddress?.addressLine2, city: e.permanentAddress?.city, state: e.permanentAddress?.state))).toList(),
        guarantorEntity: accountDetailsData.coBorrowers?.map((e) => CoBorrowerGuarantorEntity(title: 'Guarantor', firstName: e.firstName, middleName: e.middleName, lastName: e.lastName, mobileNumber: e.mobileNumber, currentAddress: borrower_details.Address(addressLine1: e.currentAddress?.addressLine1, addressLine2: e.currentAddress?.addressLine2, city: e.currentAddress?.city, state: e.currentAddress?.state), permanentAddress: borrower_details.Address(addressLine1: e.permanentAddress?.addressLine1, addressLine2: e.permanentAddress?.addressLine2, city: e.permanentAddress?.city, state: e.permanentAddress?.state))).toList()
        //TODO: add other details
        );
  }
}
