import 'package:dio/dio.dart';
import 'package:fos_collection/core/error/exception_to_failure_mapper.dart';
import 'package:fos_collection/core/network/api_config.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_request_model.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_response_model.dart';

abstract class AccountDetailsDataSource {
  Future<AccountDetailsResponseModel> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel});
}

class AccountDetailsDataSourceImpl implements AccountDetailsDataSource {
  late Dio dio;

  AccountDetailsDataSourceImpl([Dio? dioObject]) {
    dio = dioObject ?? Dio();
  }

  @override
  Future<AccountDetailsResponseModel> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel}) async {
    Response response = await dio.get("https://api-dev.mmfsl.com/collections/v1/account/allocatedetails");
    if (response.statusCode == 200) {
      return AccountDetailsResponseModel.fromJson(response.data);
    } else {
      throw exceptionToFailure(response.statusCode);
    }
  }
}
