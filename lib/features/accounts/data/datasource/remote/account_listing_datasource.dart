import 'package:dio/dio.dart';
import 'package:fos_collection/core/error/exception_to_failure_mapper.dart';
import 'package:fos_collection/core/network/api_config.dart';
import 'package:fos_collection/features/accounts/data/model/account_listing_request_model.dart';
import 'package:fos_collection/features/accounts/data/model/account_response_model.dart';

abstract class AccountListingDataSource {
  Future<AccountListingResponseModel> fetchAccountListing(
      {AccountListingReqModel? accountListingReqModel});
}

class AccountListingDataSourceImpl implements AccountListingDataSource {
  late Dio dio;

  AccountListingDataSourceImpl([Dio? dioObject]) {
    // dio = dioObject ?? DioClient().dio;
    dio = Dio();
  }

  @override
  Future<AccountListingResponseModel> fetchAccountListing(
      {AccountListingReqModel? accountListingReqModel}) async {
    // try {
    //   Response response = await dio.get(getAllotedAccountsUrl);
    //   switch (checkResponseStatus(response.status)) {
    //     case APIStatus.success:
    //       return Result.success(AccountListingResponseModel.fromJson(response.data));
    //     case APIStatus.failure:
    //       return Result.success(_databaseConnector.queryAllLeads());
    //   }
    // } catch (e) {
    //   return Result.success(_databaseConnector.queryAllLeads());
    // }
    //
    Response response = await dio.get(getAllotedAccountsUrl);
    if (response.statusCode == 200) {
      return AccountListingResponseModel.fromJson(response.data);
    } else {
      throw exceptionToFailure(response.statusCode);
    }
  }
}
