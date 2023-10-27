import 'package:dio/dio.dart';

class DioHelper{

  static Dio getDioClient(){
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://localhost:3000/",
        responseType: ResponseType.json,
      ),
    );
    dio.options.baseUrl = "http://localhost:3000/";
    return dio;
  }

}