import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../common/accordion_save_resp.dart";
import "../files/models/document_checklist_response.dart";
import "models/cpv_wavier_resp.dart";
import "../leads/models/lead_resp.dart";

part "cpv_api.g.dart";

@RestApi()
abstract class CpvApi {
  factory CpvApi(Dio dio) = _CpvApi;

  @GET("fos/api/v1/applications/{applicationId}/cpv")
  Future<CpvWavierResponse> getCpcWavierStatus(
      {@Path("applicationId") String? applicationId});

  @GET("fos/api/v1/sdui/cpv/{cpvId}")
  Future<LeadPrimaryStages> getCpvForm({
    @Path("cpvId") required String cpvId,
  });

  @GET(
      "document/api/v1/documents?leadId={leadId}&applicationNo={applicationId}&customerId={customerId}")
  Future<DocumentCheckListResponse> fetchDocumentCheckList({
    @Path("leadId") required String leadId,
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
  });
}
