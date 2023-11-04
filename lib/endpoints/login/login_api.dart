import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/login_req.dart";
import "models/login_resp.dart";

part "login_api.g.dart";

@RestApi()
abstract class LoginApi {
  factory LoginApi(Dio dio) = _LoginApi;

  @POST("auth/login")
  Future<LoginResp> login(
    @Body() LoginReq login, [
    @CancelRequest() CancelToken? cancelToken,
  ]);
}
