import "package:dio/dio.dart";

class DioHelper {
  static Dio getDioClientMockoon() {
    Dio dio = Dio(
      BaseOptions(baseUrl: "http://localhost:3001/"
          // baseUrl: "http://192.168.1.104:3000/",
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
