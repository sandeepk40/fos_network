import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../files/models/document_checklist_response.dart";
import "../leads/models/lead_resp.dart";
import "models/submit_valuation_insurance_resp.dart";

part "valuation_insurance_api.g.dart";

@RestApi()
abstract class ValuationInsuranceApi {
  factory ValuationInsuranceApi(Dio dio) = _ValuationInsuranceApi;

  @GET("fos/api/v1/sdui/application/{applicationId}/leadId/{leadId}")
  Future<List<LeadFields>> getValuationInsuranceForm({
    @Path("applicationId") required String applicationId,
    @Path("leadId") required String leadId,
  });

  @GET(
      "document/api/v1/documents?leadId={leadId}&applicationNo={applicationId}&customerId={customerId}")
  Future<DocumentCheckListResponse> fetchDocumentCheckList({
    @Path("leadId") required String leadId,
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
  });

  @POST("fos/api/v1/cpv/{cpvId}/status/{status}")
  Future<SubmitValuationInsuranceResp> completeValuationInsurance(
      @Body() Map<String, dynamic> valuationInsuranceDetailsMap);
}
