import 'package:dio/dio.dart';
import 'package:fos_collection/core/error/exception_to_failure_mapper.dart';
import 'package:fos_collection/core/network/api_config.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_request_model.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_response_model.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_response_model.dart';

abstract class AllocatedAccountsDataSource {
  Future<AllocatedAccountsResponseModel> fetchAccountListing(
      {AllocatedAccountsReqModel? accountListingReqModel});
}

class AllocatedAccountsDataSourceImpl implements AllocatedAccountsDataSource {
  late Dio dio;

  AllocatedAccountsDataSourceImpl([Dio? dioObject]) {
    // dio = dioObject ?? DioClient().dio;
    dio = Dio();
  }

  @override
  Future<AllocatedAccountsResponseModel> fetchAccountListing(
      {AllocatedAccountsReqModel? accountListingReqModel}) async {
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
      return AllocatedAccountsResponseModel.fromJson(response.data);
    } else {
      throw exceptionToFailure(response.statusCode);
    }
  }
}
