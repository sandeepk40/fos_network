import "package:dio/dio.dart";
import "package:network/endpoints/kyc/model/get_pan_number_resp.dart";
import "package:retrofit/error_logger.dart";
import "package:retrofit/http.dart";

import "../consent/models/get_document_from_url_resp.dart";
import "model/kyc_accept_resp.dart";
import "model/kyc_loan_application_req.dart";
import "model/kyc_resp.dart";
import "model/kyc_verification_response.dart";
import "model/kyc_verify_req.dart";
import "model/mask_aadhaar_req.dart";
import "model/masked_aadhaar_resp.dart";
import "model/nsdl_resp.dart";
import "model/ocr_req.dart";
import "model/ocr_resp.dart";
import "model/pan_resp.dart";
import "model/kyc_update_status_resp.dart";
import "model/name_match_req.dart";
import "model/name_match_resp.dart";
import "model/ekyc_submission_req.dart";
import "model/ekyc_submission_resp.dart";
part "kyc_api.g.dart";

@RestApi()
abstract class KycApi {
  factory KycApi(Dio dio) = _KycApi;

  @POST("kyc/api/v1/pan/verify")
  Future<NsdlResp> getIDFYResponse(
      {@Query("matchType") required String matchType,
      @Body() required KycVerifyReq leadDetailsMap});

  @POST("kyc/api/v1/pan/save")
  Future<PanResp> savePAN({@Body() required Map<String, dynamic> panDetails});

  @POST("kyc/api/v1/pan")
  Future<NsdlResp> getNSDLResponse(
      {@Query("verify") required bool verify,
      @Body() required KycVerifyReq kycVerifyReq});

  @POST("kyc/api/v2/pan")
  Future<NsdlResp> getNSDLResponseV2({
    @Query("verify") required bool verify,
    @Body() required KycVerifyReq kycVerifyReq,
  });

  @POST("kyc/api/v1/documentScan")
  Future<OCRResp> getOCRResponse({@Body() required OCRReq ocrReq});

  @POST("fos/api/v1/mkyc")
  Future<KYCResp> sendKycData(@Body() Map<String, dynamic> kycDetailsMap);

  @POST("fos/api/v1/ekyc")
  Future<KycAcceptResp> sendEKycData(
      @Body() KycLoanApplicationReq eKycDetailsMap);

  @POST("kyc/api/v1/ekyc/update-status")
  Future<KycUpdateStatusResp> sendEKycUpdateStatus({
    @Query("applicationId") required String applicationId,
    @Query("customerId") required String customerId,
  });

  @GET("{path}")
  Future<GetUploadedDocumentResp> getKYCDocument(
      {@Path("path") required String path});

  @POST("kyc/api/v1/documentMask")
  Future<MaskedAadhaarResp> maskAadhaarDocument(
      {@Body() required MaskAadhaarReq? maskAadhaarReq});

  @POST("kyc/api/v1/{applicationId}/kycVerificationStatusUpdate/{customerId}")
  Future<KycVerificationResponse> updateKYCVerificationStatus(
      {@Query("selectedMode") String? selectedMode,
      @Path("applicationId") required String applicationId,
      @Path("customerId") required String customerId});

  @GET("kyc/api/v1/{customerId}/pan")
  Future<GetPanNumberResp> getPanNumber(
      {@Path("customerId") required String customerId});

  @POST("kyc/api/v1/match/name")
  Future<NameMatchResp> matchNames(
      {@Body() required NameMatchReq nameMatchReq});

  @POST("fos/api/v1/ekyc")
  Future<EkycSubmissionResp> submitEkyc({
    @Header("userId") required String userId,
    @Body() required EkycSubmissionReq ekycSubmissionReq,
  });

  //TODO : pegasus - revisit CKYC
// @POST("api/v1/l2d/kyc/{leadId}")
// Future<KYCDetailsResp> sendKYCDetails(
//     {@Path("leadId") required String leadId,
//     @Body() required Map<String, dynamic> kycDetailsMap});
//
// @POST("api/v1/l2d/kyc/accept/{leadId}")
// Future<KycAcceptResp> acceptKyc(
//     @Path("leadId") String leadId, @Body() KycAcceptReq acceptReq);
}
