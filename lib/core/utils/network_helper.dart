import "package:dio/dio.dart";

class DioHelper {
  static Dio getDioClientMockoon() {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://localhost:3001/",
      ),
    );
    return dio;
  }

  static Dio getDioClient() {
    return Dio(
      BaseOptions(
        baseUrl: "https://api-dev.mmfsl.com/",
      ),
    );
  }
}
