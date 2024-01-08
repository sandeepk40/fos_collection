import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/notifications_response_model.dart";
part "notifications_api.g.dart";


@RestApi()
abstract class NotificationsApi {
  factory NotificationsApi(Dio dio) = _NotificationsApi;

  @POST("notification/readNotifications")
  Future<NotificationsResponseModel> fetchNotifications();
}
import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/notifications_response_model.dart";
part "notifications_api.g.dart";


@RestApi()
abstract class NotificationsApi {
  factory NotificationsApi(Dio dio) = _NotificationsApi;

  @POST("notification/readNotifications")
  Future<NotificationsResponseModel> fetchNotifications();
}
