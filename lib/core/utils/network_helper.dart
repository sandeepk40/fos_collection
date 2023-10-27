import 'package:dio/dio.dart';

class DioHelper {
  static Dio getDioClientMockoon() {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://localhost:3000/",
        responseType: ResponseType.json,
      ),
    );
    dio.options.baseUrl = "http://localhost:3000/";
    return dio;
  }

  static Dio getDioClient() {
    return Dio(
      BaseOptions(
        baseUrl: "https://api-dev.mmfsl.com/collections/v1/",
        responseType: ResponseType.json,
      ),
    );
    ;
  }
}
