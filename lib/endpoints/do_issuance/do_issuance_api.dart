import "package:dio/dio.dart";
import "package:retrofit/error_logger.dart";
import "package:retrofit/http.dart";

import "models/ta_adjustment_config_resp.dart";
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

  @GET("fos/api/v1/disbursement/fetch-disbursement-config")
  Future<TaAdjustmentConfigResp> getTaAdjustmentConfiguration(
      {@Query("leadId") required String leadId,
      @Query("dealerCode") required String dealerCode,
      @Query("brokerCode") required String brokerCode});
}
