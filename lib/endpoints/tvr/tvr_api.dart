import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/tvr_remarks_resp.dart";

part "tvr_api.g.dart";

@RestApi()
abstract class TVRApi {
  factory TVRApi(Dio dio) = _TVRApi;

  @GET("backoffice/api/v1/applications/{applicationId}/pre-do-remarks")
  Future<TVRRemarksResp> getTVRRemarks(
      {@Path("applicationId") required String applicationId});
}
