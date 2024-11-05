import "package:dio/dio.dart";
import "package:retrofit/error_logger.dart";
import "package:retrofit/http.dart";

import "models/get_opc_content_resp.dart";
import "models/opc_submit_req.dart";
import "models/opc_submit_resp.dart";

part "opc_api.g.dart";

@RestApi()
abstract class OPCApi {
  factory OPCApi(Dio dio) = _OPCApi;

  @POST("users/submitconsent")
  Future<OPCSubmitResp> opcSubmitConsent({
    @Body() required OPCSubmitReq body,
  });

  @GET("users/consentcontent")
  Future<GetOPCContentResp> getOPCConsentContent();
}
