import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/do_issuance_basic_resp.dart";
import "models/ta_adjustment_proceed_req.dart";

part "do_issuance_api.g.dart";

@RestApi()
abstract class DoIssuanceAPI {
  factory DoIssuanceAPI(Dio dio) = _DoIssuanceAPI;

  @POST("fos/api/v1/{applicationId}/ta-adjustment")
  Future<DoIssuanceBasicResp> taAdjustmentProceed(
      {@Path("applicationId") required String applicationId,
      @Body() required TaAdjustmentProceedReq taAdjustmentProceedReq});
}
