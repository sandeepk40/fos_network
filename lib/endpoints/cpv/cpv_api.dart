import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../common/accordion_save_resp.dart";
import "models/cpv_wavier_resp.dart";
import "models/residential_detail_req.dart";
import "models/residential_detail_resp.dart";

part "cpv_api.g.dart";

@RestApi()
abstract class CpvApi {
  factory CpvApi(Dio dio) = _CpvApi;

  @POST("customer/api/v1/cpv/{cpvId}/residentialDetails")
  Future<ResidentialDetailResp> saveResidentialDetail(
      {@Path("cpvId") String? cpvId,
      @Body() required ResidentialDetailReq changeRequest});

  @POST("{path}")
  Future<AccordionSaveResp> saveAccordion(
      {@Path("path") required String path,
      @Body() required Map<String, dynamic> accordionDetailsMap});

  @GET("fos/api/v1/applications/{applicationId}/cpv")
  Future<CpvWavierResponse> getCpcWavierStatus(
      {@Path("applicationId") String? applicationId});
}
