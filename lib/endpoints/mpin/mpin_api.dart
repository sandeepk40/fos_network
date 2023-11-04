import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/mpin_resp.dart";

part "mpin_api.g.dart";

@RestApi()
abstract class MPINApi {
  factory MPINApi(Dio dio) = _MPINApi;

  @POST("fos/api/v1/mpin")
  Future<MPINResp> setMPIN({@Body() required Map<String, dynamic> data});
}
