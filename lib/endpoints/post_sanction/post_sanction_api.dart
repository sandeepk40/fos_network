import "package:dio/dio.dart";
import "package:network/endpoints/bank/bank_detail_response_model.dart";
import "package:retrofit/retrofit.dart";

import "../common/document_get_resq.dart";
import "../sanction/models/verify_vahan/verify_vahan_req.dart";
import "../sanction/models/verify_vahan/verify_vahan_res.dart";
import "models/account_verification_request.dart";
import "models/account_verification_response.dart";
import "models/check_deviation_for_repayment_response.dart";
import "models/deviation_for_cash_request.dart";
import "models/deviation_for_cash_response.dart";
import "models/disbursement_basic_resp.dart";
import "models/mandate_proceed_req.dart";
import "models/mandate_resp.dart";
import "models/save_dde_response.dart";
import "models/upload_mandate_document_req.dart";
import "models/upload_mandate_document_resp.dart";

part "post_sanction_api.g.dart";

@RestApi()
abstract class PostSanctionAPI {
  factory PostSanctionAPI(Dio dio) = _PostSanctionAPI;

  @POST("backoffice/api/v1/generate-documents")
  Future<DisbursementBasicResp> generateDocuments(
      {@Body() required Map<String, dynamic> data});

  @GET("backoffice/api/v1/documents/{path}")
  Future<DocumentGetResp> getDocumentFromURL(
      {@Path("path") required String path});

  @POST("backoffice/api/v1/initiate-e-stamp")
  Future<DisbursementBasicResp> initiateEStamp(
      {@Body() required Map<String, dynamic> data});

  @POST("backoffice/api/v1/initiate-e-sign")
  Future<DisbursementBasicResp> initiateESign(
      {@Body() required Map<String, dynamic> data});

  @POST("backoffice/api/v1/initiate-mandate")
  Future<MandateResp> initiateMandate(
      {@Body() required Map<String, dynamic> data});

  @POST("backoffice/api/v2/initiate-mandate")
  Future<MandateResp> initiateMandateV2(
      {@Body() required Map<String, dynamic> data});

  @POST("backoffice/api/v1/{applicationId}/disbursement/proceed")
  Future<DisbursementBasicResp> proceed(
      {@Path("applicationId") required String applicationId});

  @POST("fos/api/v1/{applicationId}/disbursement/mandate/proceed")
  Future<DisbursementBasicResp> mandateProceed(
      {@Path("applicationId") required String applicationId,
      @Body() required MandateProceedReq mandateProceedReq});

  @POST("backoffice/api/v1/documents/mandate/upload/{documentType}")
  Future<UploadMandateDocumentResp> uploadMandateDocument(
      {@Path("documentType") required String documentType,
      @Body() required UploadMandateDocumentReq uploadMandateDocumentReq});

  @POST("backoffice/api/v2/documents/manual-sign")
  Future<DisbursementBasicResp> uploadManualDocuments(
      {@Query("documentId") String? documentId,
      @Body() required UploadMandateDocumentReq uploadMandateDocumentReq});

  @POST("fos/api/v1/post-sanction/dde/proceed")
  Future<SaveDDEResponse> checkDDEStageDetails(
      {@Body() required Map<String, dynamic> data});

  @GET("master/api/v2/bank/{ifscCode}/getBankDetails")
  Future<BankDetailResponseModel> getBankDetail(
      {@Path("ifscCode") required String ifscCode});

  @POST("{path}")
  Future<AccountVerificationResponse> accountVerification({
    @Path("path") required String path,
    @Body() required AccountVerificationRequest accountVerificationRequest,
  });

  @GET("backoffice/api/v2/checkDeviationForRepayment")
  Future<CheckDeviationForRepaymentResponse> checkDeviationForRepayment(
      {@Query("repaymentMode") required String repaymentMode,
      @Query("applicationId") required String applicationId});

  @POST("backoffice/api/v1/beRaisedDeviations")
  Future<DeviationForCashResponse> raiseDeviation({
    @Body() required DeviationForCashRequest deviationForCashRequest,
  });

  @POST("loan/api/v1/vehicle/fetch-details")
  Future<VerifyVahanResp> verifyVahan({
    @Body() required VerifyVahanReq verifyVahanReq,
  });
}
