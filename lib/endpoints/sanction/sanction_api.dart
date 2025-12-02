import "package:dio/dio.dart";
import "package:network/endpoints/sanction/models/asset_code_resp.dart";
import "package:network/endpoints/sanction/models/reset_bank_details/reset_bank_details_res.dart";
import "package:network/repository/models/result.dart";
import "package:retrofit/retrofit.dart";

import "../leads/models/change_request_resp.dart";
import "../leads/models/dedupe_details_resp.dart";
import "../leads/models/no_offer_req.dart";
import "../leads/models/no_offer_resp.dart";
import "../leads/models/offer_select_save_resp.dart";
import "../leads/models/sanction_isdefferal_resp.dart";
import "../sanction/models/sanction_check_api_req.dart";
import "models/account_aggregator_req.dart";
import "models/account_aggregator_response.dart";
import "models/digital_verification_data_res.dart";
import "models/itrSubmissionResponse.dart";
import "models/asset_update_req.dart";
import "models/asset_update_res.dart";
import "models/deviations_and_conditions_req.dart";
import "models/deviations_and_conditions_response.dart";
import "models/insurance_add_ons/calculate_premium_req.dart";
import "models/insurance_add_ons/calculate_premium_resp.dart";
import "models/insurance_add_ons/mls_get_resp.dart";
import "models/insurance_add_ons/mls_req.dart";
import "models/insurance_add_ons/mls_resp.dart";
import "models/itr_submission_req.dart";
import "models/loan_update_req.dart";
import "models/loan_update_res.dart";
import "models/payout_details/broker_payout_details/broker_payout_details_get_resp.dart";
import "models/payout_details/broker_payout_list/broker_payout_data_resp.dart";
import "models/payout_details/dealer_payout_details/dealer_payout_details_get_resp.dart";
import "models/payout_details/payout_details_request.dart";
import "models/payout_details/save_payout_details_resp.dart";
import "models/probable_match/selected_matches_request.dart";
import "models/probable_match/selected_matches_response.dart";
import "models/qde23_proceed_req.dart";
import "models/qde23_proceed_res.dart";
import "models/repayment/generate_repayment_schedule_req.dart";
import "models/repayment/generate_repayment_schedule_resp.dart";
import "models/repayment/repayment_form_data_resp.dart";
import "models/reset_sanction_status_req.dart";
import "models/reset_sanction_status_res.dart";
import "models/sanction_offer_proceed_api_req.dart";
import "models/soa_analysis_request.dart";
import "models/soa_analysis_response.dart";
import "models/soa_analysis_summary_response.dart";
import "models/total_exposure_cad_limit_resp.dart";
import "models/upload_bank_statement/upload_bank_statement_req.dart";
import "models/upload_bank_statement/upload_bank_statement_res.dart";
import "models/user_application_details_res.dart";
import "models/uw_approval_res.dart";
import "models/vahan_verify/vahan_verify_req.dart";
import "models/vahan_verify/vahan_verify_res.dart";
import "models/vahan_verify/verify_vahan_req_zoop.dart";
import "models/vahan_verify/verify_vahan_resp_zoop.dart";
import "models/vehicle_dedupe/vehicle_dedupe_api_response.dart";
import "models/verify_vahan/verify_vahan_req.dart";
import "models/verify_vahan/verify_vahan_res.dart";

part "sanction_api.g.dart";

@RestApi()
abstract class SanctionApi {
  factory SanctionApi(Dio dio) = _SanctionApi;

  @POST("fos/api/v3/sanction")
  Future<DedupeDetailsRespV1> sendSanctionCheck(
    @Body() SanctionCheckDetailsReq sanctionCheckDetailsReq, {
    @Query("isNewOfferRequired") bool? isNewOfferRequired,
  });

  @POST("fos/api/v3/sanction")
  Future<DedupeDetailsRespV2> sendSanctionCheckV2(
    @Body() SanctionCheckDetailsReq sanctionCheckDetailsReq, {
    @Query("isNewOfferRequired") bool? isNewOfferRequired,
  });

  @POST("fos/api/v3/sanction")
  Future<dynamic> sendSanctionCheckDynamicV2(
    @Body() SanctionCheckDetailsReq sanctionCheckDetailsReq, {
    @Query("isNewOfferRequired") bool? isNewOfferRequired,
  });

  @POST("fos/api/v1/asset/vehicle-dedupe?applicationId={applicationId}")
  Future<VehicleDedupeApiResponse> vehicleDedupeCheckReq(
    @Body() Map<String, dynamic> vehicleDedupeCheckReq,
    @Path("applicationId") String applicationId,
  );

  @POST("fos/api/v1/asset/verify-asset")
  Future<VahanVerifyRes> vahanVerification(
    @Body() VahanVerifyReq vahanVerifyReq,
  );

  @POST("fos/api/v2/applications/{applicationId}/offers/{offerId}")
  Future<ChangeRequestResp> changeRequest(
      @Path("offerId") String offerId,
      @Path("applicationId") String applicationId,
      @Body() Map<String, dynamic> request);

  @POST(
      "fos/api/v2/applications/{applicationId}/offers/{offerId}/deviation-conditions")
  Future<DeviationsAndCondtionsResponse> submitDeviationsAndConditions(
      @Path("offerId") String offerId,
      @Path("applicationId") String applicationId,
      @Body() DeviationsAndConditionsReq request);

  @POST("fos/api/v1/application/{applicationId}/offer/{offerId}/insurance")
  Future<MlsResp> saveMlsFormData(
      {@Path("offerId") required String offerId,
      @Path("applicationId") required String applicationId,
      @Body() required MlsReq mlsReq});

  @GET("offer/api/v1/offers/{offerId}/insurance")
  Future<MlsGetResp> getMlsFormData({@Path("offerId") required String offerId});

  @POST("fos/api/v1/no-offer/proceed")
  Future<NoOfferResp> noOfferRequest({@Body() required NoOfferReq noOfferReq});

  @POST("fos/api/v1/offer/proceed")
  Future<DedupeDetailsRespV1> selectOfferRequest({
    @Header("userId") required String userId,
    @Body() required OfferSelectReq selectReq,
  });

  @POST("fos/api/v2/sanction/dedupe/proceed")
  Future<SelectedMatchesResponse> updateSelectedMatchesForProbableMatches(
      {@Body() required SelectedMatchesRequest selectedMatchesRequest});

  @POST("offer/api/v1/offers/{offerId}/repayment-schedule/generate")
  Future<GenerateRepaymentScheduleResp> generateRepaymentSchedule(
      {@Path("offerId") required String offerId,
      @Body()
      required GenerateRepaymentScheduleReq generateRepaymentScheduleReq});

  @GET("customer/api/v1/customers/{customerId}/dedupe")
  Future<DedupeDetailsRespV1> getProbableMatches(
      {@Path("customerId") required String customerId});

  @POST("offer/api/v1/offers/select?offerId={offerId}")
  Future<OfferSelectSaveResp> saveSelectOfferId(
      {@Path("offerId") required String id});

  @GET("loan/api/v1/applications/{applicationId}")
  Future<UserApplicationDetailsResp> getUserApplicationDetails({
    @Path("applicationId") required String applicationId,
  });

  @POST("fos/api/v1/sanction/reset")
  Future<ResetSanctionStatusRes> resetSanctionStatus({
    @Body() required ResetSanctionStatusReq resetSanctionStatusReq,
  });

  @POST("fos/api/v1/application/{applicationId}/uw-approval")
  Future<UwApprovalRes> uwApproval({
    @Path("applicationId") required String applicationId,
  });

  @POST("fos/api/v1/sanction/qde2/proceed")
  Future<Qde23ProceedRes> qde2Proceed(
      {@Body() required Qde23ProceedReq qde23proceedReq});

  @POST("fos/api/v1/sanction/qde3/proceed")
  Future<Qde23ProceedRes> qde3Proceed(
      {@Body() required Qde23ProceedReq qde23proceedReq});

  @POST("loan/api/v1/applications/{applicationId}/loan/update")
  Future<LoanUpdateRes> loanUpdate({
    @Path("applicationId") required String applicationId,
    @Body() required LoanUpdateReq loanUpdateReq,
  });

  @POST("loan/api/v1/applications/{applicationId}/asset/update")
  Future<AssetUpdateRes> assetUpdate({
    @Path("applicationId") required String applicationId,
    @Body() required AssetUpdateReq assetUpdateReq,
  });

  @GET("backoffice/api/v1/isDeferralPresent")
  Future<SanctionIsDefferalPresentResp> isDefferalPresent(
      {@Query("leadId") required String leadId});

  @POST("fos/api/v1/offer/{offerId}/insurance/mibl-premium-calculation")
  Future<CalculatePremiumResp> calculatePremium({
    @Path("offerId") required String offerId,
    @Body() required CalculatePremiumReq calculatePremiumReq,
  });

  @GET("loan/api/v2/applications/{applicationId}/payout")
  Future<DealerPayoutDetailsGetResp> fetchPayoutDetailsData(
      {@Path("applicationId") required String applicationId});

  @POST("loan/api/v2/applications/{applicationId}/payout")
  Future<SavePayoutiDetailsResp> savePayoutDetailsData(
      {@Path("applicationId") required String applicationId,
      @Body() required PayoutDetailsRequest request});

  @GET("master/api/v1/broker/{branchCode}")
  Future<BrokerPayoutDataResp> fetchBrokerList(
      {@Path("branchCode") required String branchCode});

  @GET(
      "master/api/v1/broker?brokerCode={brokerCode}&verticalCode={verticalCode}&contractType={contractType}&amount={sanctionedAmount}")
  Future<BrokerPayoutDetailsGetResp> fetchBrokerPayoutDetailsData({
    @Path("brokerCode") required String brokerCode,
    @Path("verticalCode") required String verticalCode,
    @Path("contractType") required String contractType,
    @Path("sanctionedAmount") required String sanctionedAmount,
  });

  @GET("fos/api/v1/cad_limit/{leadId}")
  Future<TotalExposureCadLimitResponse> cadlimitTotalExposure(
      {@Header("userId") required String userId,
      @Path("leadId") required String leadId});

  @POST("loan/api/v1/vehicle/fetch-details")
  Future<VerifyVahanResp> verifyVahan({
    @Body() required VerifyVahanReq verifyVahanReq,
  });

  @POST("loan/api/v1/vehicle/fetch-details")
  Future<VerifyVahanRespZoop> verifyVahanZoop({
    @Body() required VerifyVahanReqZoop verifyVahanReq,
  });

  @POST("customer/api/v1/customers/{customerId}/soaAnalysis")
  Future<SOAAnalysisResponse> soaAnalysisRequest({
    @Body() required SOAAnalysisRequest soaAnalysisRequest,
    @Path("customerId") required String customerId,
  });

  @GET("customer/api/v1/customers/{customerId}/soaAnalysis")
  Future<SoaAnalysisSummaryResponse> fetchSOAAnalysisData(
      {@Path("customerId") required String customerId});
  @POST("customer/itr/start")
  Future<ItrSubmissionResponse> itrSubmissionRequest({
    @Body() required ItrSubmissionReq submissionReq,
  });

  @POST("customer/api/v1/perfios/upload")
  Future<UploadBankStatementRes> uploadEPdfBankStatement({
    @Body() required UploadBankStatementReq uploadBankStatementReq,
  });

  @GET("customer/api/v1/customers/{customerId}/digital-verification-data")
  Future<DigitalVerificationDataRes> fetchItrBankStatementDetails(
      {@Path("customerId") required String customerId});

  @POST("customer/api/v1/pirimid/sendlink")
  Future<AccountAggregatorResponse> sendSMSRequestAccountAggregator({
    @Body() required AccountAggregatorReq request,
  });

  @POST("customer/api/v1/pirimid/resendlink")
  Future<AccountAggregatorResponse> reSendSMSRequestAccountAggregator({
    @Body() required AccountAggregatorReq request,
  });

  @GET("offer/api/v1/offers/{offerId}/repayment-schedule")
  Future<RepaymentFormDataResp> fetchRepaymentFormData({
    @Path("offerId") String? offerId,
  });

  @POST("customer/api/v1/customers/{customerId}/reset-digital-bankdata")
  Future<ResetBankDetailsRes> resetBankDetails(
      {@Path("customerId") required String customerId});

  @GET("master/dealerAsset")
  Future<AssetCodeResponse> getAssetCodes(
      {@Query("verticalCode") required String verticalCode,
      @Query("dealerCode") required String dealerCode});
}
