import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../files/models/document_checklist_response.dart";
import "models/get_valuation_report_resp.dart";
import "models/initiate_valuation_resp.dart";
import "models/submit_valuation_insurance_resp.dart";
import "models/valuation_insurance_sdui_resp.dart";

part "valuation_insurance_api.g.dart";

@RestApi()
abstract class ValuationInsuranceApi {
  factory ValuationInsuranceApi(Dio dio) = _ValuationInsuranceApi;

  @GET(
      "fos/api/v1/sdui/valuation-insurance/{applicationId}/lead/{leadId}/userId/{userId}/dealerType/{dealerType}")
  Future<ValuationInsuranceSDUIResp> getValuationInsuranceForm({
    @Path("applicationId") required String applicationId,
    @Path("leadId") required String leadId,
    @Path("userId") required String userId,
    @Path("dealerType") required String dealerType,
    @Query("isAllFieldsMandatory") required bool isAllFieldsMandatory,
    @Query("appVersion") String? appVersion,
  });

  @GET(
      "document/api/v2/documents?leadId={leadId}&applicationNo={applicationId}&customerId={customerId}")
  Future<DocumentCheckListResponse> fetchDocumentCheckList({
    @Path("leadId") required String leadId,
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
  });

  @POST("fos/api/v1/valuation-insurance/{applicationId}")
  Future<SubmitValuationInsuranceResp> completeValuationInsurance(
      {@Path("applicationId") required String applicationId,
      @Body() required Map<String, dynamic> valuationInsuranceDetailsMap});

  @POST("fos/api/v1/sanction/submitHardValuation")
  Future<SubmitValuationInsuranceResp> submitHardValuationInsurance(
      {@Body() required Map<String, dynamic> hardValuationRequest});

  @POST("loan/api/v1/valuation/initiate")
  Future<InitiateValuationResponse> initiateValuattionInsurance(
      {@Body() required Map<String, dynamic> externalValuationReq});

  @POST("loan/api/v1/valuation/report")
  Future<GetValuationReportResp> getValuattionInsuranceReport(
      {@Body() required Map<String, dynamic> externalValuationReq});
}
