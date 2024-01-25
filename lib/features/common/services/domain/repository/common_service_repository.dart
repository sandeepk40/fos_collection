import "package:dio/dio.dart";
import "../../data/respository_impl/common_service_repository_impl.dart";

abstract class CommonServiceRepository {
  Future<bool> saveErrorApiDetailsIntoDB({
    Map? requestBody,
    required Response response,
    required String page,
    String? comments,
  });

  Future<DBStatus> sendErrorApiDetailsToServer();
}
