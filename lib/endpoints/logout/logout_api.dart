import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/logout_resp.dart";

part "logout_api.g.dart";

@RestApi()
abstract class LogoutApi {
  factory LogoutApi(Dio dio) = _LogoutApi;

  @POST("user/api/v1/logout")
  Future<LogoutResp> logout();
}
