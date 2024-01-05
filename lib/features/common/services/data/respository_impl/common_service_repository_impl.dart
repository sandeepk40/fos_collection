import "package:network/repository/models/result.dart";

import "../../../../../network/network_service.dart";
import "../datasource/common_service_api.dart";
import "../models/send_error_api_details_req.dart";

abstract class CommonServiceRepository {}

class CommonServiceRepositoryImpl implements CommonServiceRepository {
  late CommonServiceApi commonServiceApi;

  CommonServiceRepositoryImpl({CommonServiceApi? commonServiceApi}) {
    this.commonServiceApi =
        commonServiceApi ?? CommonServiceApi(CollectionNetworkClient().dio);
  }

  Future<bool> sendErrorApiDetails(
      {required SendErrorApiDetailsReq requestModel}) async {
    try {
      var response = await commonServiceApi.sendErrorApiDetails(
          requestBody: requestModel.toJson());
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return true;
        case APIStatus.failure:
          return false;
      }
    } catch (e) {
      return false;
    }
  }
}
