import "package:dio/dio.dart";

class DioHelper {
  static Dio getDioClientMockoon() {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://192.168.1.5:3001/",
        responseType: ResponseType.json,
      ),
    );
    dio.options.baseUrl = "http://192.168.1.5:3001/";
    return dio;
  }

  static Dio getDioClient() {
    return Dio(
      BaseOptions(
        baseUrl: "https://api-dev.mmfsl.com/collections/v1/",
        responseType: ResponseType.json,
      ),
    );

  }
}
