import "package:dio/dio.dart";
import "package:retrofit/error_logger.dart";
import "package:retrofit/http.dart";

import "model/notification_resp.dart";
import "model/read_notification_resp.dart";

part "notification_api.g.dart";

@RestApi()
abstract class NotificationApi {
  factory NotificationApi(Dio dio) = _NotificationApi;

  @GET("fos/api/v1/notifications")
  Future<NotificationResp> getNotifications();

  @POST("fos/api/v1/notifications")
  Future<ReadNotificationResp> markNotificationIsRead({
    @Body() required Map<String, dynamic> body,
  });
}
