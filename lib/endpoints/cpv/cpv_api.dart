import "package:dio/dio.dart";
import "package:network/endpoints/common/mf_resp.dart";
import "package:retrofit/retrofit.dart";

import "../files/models/document_checklist_response.dart";
import "../files/models/location_fetch_reponse.dart";
import "../leads/models/lead_resp.dart";
import "models/cpv_wavier_resp.dart";
import "models/submit_cpv_resp.dart";

part "cpv_api.g.dart";

@RestApi()
abstract class CpvApi {
  factory CpvApi(Dio dio) = _CpvApi;

  @GET("fos/api/v1/applications/{applicationId}/cpv")
  Future<CpvWavierResponse> getCpcWavierStatus(
      {@Path("applicationId") String? applicationId});

  @GET("fos/api/v1/sdui/application/{applicationId}/cpv/{cpvId}")
  Future<LeadPrimaryStages> getCpvForm({
    @Path("applicationId") required String applicationId,
    @Path("cpvId") required String cpvId,
    @Query("cpvReferenceEnabled") required bool isCpvFeatureEnabled,
    @Query("customerId") required String customerId,
  });

  @GET(
      "document/api/v1/documents?leadId={leadId}&applicationNo={applicationId}&customerId={customerId}")
  Future<DocumentCheckListResponse> fetchDocumentCheckList({
    @Path("leadId") required String leadId,
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
  });

  @POST("fos/api/v1/cpv/{cpvId}/status/{status}")
  Future<SubmitCpvResp> completeCpv({
    @Path("cpvId") required String cpvId,
    @Path("status") required String status,
    @Body() required Map<String, dynamic> body,
  });

  @POST("customer/api/v1/cpv/{cpvId}/distance")
  Future<FetchLocationDistanceResponse> fetchLocationDistance(
      {@Path("cpvId") required String cpvId,
      @Body() required Map<String, dynamic> addressDetailsMap});

  @POST("backoffice/api/v1/beRaisedDeviations")
  Future<MfResponse> beRaisedDeviations(
      {@Body() required Map<String, dynamic> beDeviationRequest});

  @POST("customer/api/v1/customers/pushVisitData")
  Future<MfResponse> pushVisitData({
    @Body() required Map<String, dynamic> pushVisitData,
    @Query("applicationId") required String applicationId,
  });

}
