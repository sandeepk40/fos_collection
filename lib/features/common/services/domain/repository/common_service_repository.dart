import "package:dio/dio.dart";

abstract class CommonServiceRepository {
  Future<bool> sendErrorApiDetails({
    Map? requestBody,
    required Response response,
    required String page,
    String? comments,
  });
}
