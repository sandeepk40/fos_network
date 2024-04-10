import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/cpc_validation_resp.dart";

part "cpc_validation_api.g.dart";

@RestApi()
abstract class CpcValidationApi {
  factory CpcValidationApi(Dio dio) = _CpcValidationApi;

  @GET("backoffice/api/v1/applications/{applicationId}/pre-do-remarks")
  Future<CpcValidationResp> getCpcValidation(
      {@Path("applicationId") required String applicationId});
}
