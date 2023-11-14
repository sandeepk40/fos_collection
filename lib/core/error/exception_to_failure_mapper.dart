import "package:dio/dio.dart";

import "collection_exception.dart";

CollectionException exceptionToFailure(int? responseCode) {
  switch(responseCode){
    case 404:
      return NotFoundFailure();
    case 400:
      return BadRequestFailure();
    case 500:
      return InternalServerFailure();
    default:
      return UnknownFailure();
  }
}

CollectionException getServiceError(DioException exception) {
  String errCode = "";
  String errMsg = "";
  switch (exception.type) {
    case DioExceptionType.connectionError:
      errCode = "1001";
      errMsg = "Connection Error";
      break;
    case DioExceptionType.connectionTimeout:
      errCode = "1002";
      errMsg = "Connection Timeout";
      break;
    case DioExceptionType.receiveTimeout:
      errCode = "1003";
      errMsg = "Received Timeout Error";
      break;
    case DioExceptionType.sendTimeout:
      errCode = "1004";
      errMsg = "Send Timeout Error";
      break;
    case DioExceptionType.badResponse:
      errCode = "1005";
      errMsg = "Bad Response Error";
      break;
    case DioExceptionType.badCertificate:
      errCode = "1006";
      errMsg = "Bad Certificate Error";
      break;
    case DioExceptionType.unknown:
      errCode = "1007";
      errMsg = "Unknown Error";
      break;
    default:
      errCode = "1007";
      errMsg = "Unknown Error";
  }

  return ServiceError(errCode, errMsg);
}


