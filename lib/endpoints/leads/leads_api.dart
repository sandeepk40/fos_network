import "package:dio/dio.dart";
import "package:network/endpoints/consent/models/verify_mobile_number_resp.dart";
import "package:retrofit/retrofit.dart";

import "../common/accordion_save_resp.dart";
import "../common/document_get_resq.dart";
import "../files/models/lead_search_response.dart";
import "../files/models/loan_status_response.dart";
import "../sanction/models/reset_accordion_check_req_model.dart";
import "../sanction/models/reset_accordion_check_res_model.dart";
import "../sanction/models/save_accordion_api_req.dart";
import "../sanction/models/save_accordion_api_res.dart";
import "models/address_verification_resp.dart";
import "models/applications_resp.dart";
import "models/asset_details_req.dart";
import "models/asset_details_resp.dart";
import "models/assigned_task_resp.dart";
import "models/cpv_req.dart";
import "models/customer_detail_resp.dart";
import "models/dedupe_details_resp.dart";
import "models/execute_bre_resp.dart";
import "models/lead_resp.dart";
import "models/pcl_req.dart";
import "models/pcl_resp.dart";
import "models/rc_limit/rc_limit_status_req.dart";
import "models/rc_limit/rc_limit_status_resp.dart";
import "models/registration_req.dart";
import "models/registration_resp.dart";
import "models/sanction_details_resp.dart";
import "models/secondary_applicant/create_customer_req.dart";
import "models/secondary_applicant/create_customer_resp.dart";
import "models/secondary_applicant/delete_customer_resp.dart";
import "models/user_search_resp.dart";
import "models/withdraw/withdraw_req.dart";
import "models/withdraw/withdraw_resp.dart";

part "leads_api.g.dart";

@RestApi()
abstract class LeadsApi {
  factory LeadsApi(Dio dio) = _LeadsApi;

  @GET("fos/api/v1/leads")
  Future<ApplicationsResp> fetchApplicationLists({
    @Query("pgNo") int? pageNo,
    @Query("sectors") String? sectors,
    @Query("status") String? status,
  });
  //TODO:- 19-12-2024 @Query("pgNo") is coming from CoApp

  @GET("fos/api/v3/sdui/leads/{leadId}/applicants/{applicantId}")
  Future<LeadResp> serverDrivenConsent({
    @Path("leadId") required String leadId,
    @Query("applicantType") required String applicantType,
    @Query("isMahindraStaffDeclarationFeatureEnabled")
    required bool isMahindraStaffDeclarationFeatureEnabled,
    @Query("isNewCoAppGuarantor") bool? isNewCoAppGuarantor,
    @Query("qde1aEnabled") bool? qde1aEnabled,
    @Path("applicantId") required String applicantId,
    @Query("reqStage") String? reqStage,
    @Query("appVersion") String? appVersion,
  });
  //TODO:- 19-12-2024 @Query("reqStage") is coming from CoApp

  @GET("customer/api/assigned-cpv/{applicationId}")
  Future<AssignedCPVResp> getAssignedCpv(
      {@Path("applicationId") required String applicationId});

  @POST("user/api/v1/device")
  Future<RegistrationResp> registerDevice(
      @Body() RegistrationReq registrationReq);

  @POST("fos/api/v1/leads/{leadId}/withdraw")
  Future<WithdrawResp> withdraw(
      @Path("leadId") String leadId, @Body() WithdrawReq withdrawReq);

  @POST("{path}")
  Future<AccordionSaveResp> saveAccordion({
    @Path("path") required String path,
    @Body() required Map<String, dynamic> accordionDetailsMap,
    @Query("proceed") bool? isProceed,
  });

  // @POST("path")
  // Future<LocationResp> postUserLocation(
  //     {@Header("userId") required String userId,
  //     @Body() LocationReq locationReq});

  @POST("lead/api/v1/leads/{leadId}/applicants")
  Future<CreateCustomerResp> createSecondaryApplicant(
      {@Path("leadId") required String leadId,
      @Body() required CreateCustomerReq customerReq});

  @POST("fos/api/v1/leads/{leadId}/applicants/{applicantId}/delete")
  Future<DeleteCustomerResp> deleteSecondaryApplicant(
      {@Path("leadId") required String leadId,
      @Path("applicantId") required String applicantId});

  @GET("fos/api/v1/bre/dedupe/{customerId}")
  Future<DedupeDetailsRespV2> getDedubeDetails(
      {@Path("customerId") required String customerId});

  @POST("loan/api/v1/application/{applicationId}/asset")
  Future<AssetDetailsResp> saveAssetDetails(
      @Path("applicationId") String applicationId,
      @Body() AssetDetailsReq assetDetailsReq);

  @POST("/loan/api/v1/pcl/capture")
  Future<PCLResp> recheckPCL(@Body() PCLRequest requestData);

  @POST("api/v1/l2d/sanction/{leadId}")
  Future<SanctionDetailsResp> sendSanctionDetails(
      {@Path("leadId") required String leadId,
      @Body() required Map<String, dynamic> sanctionDetailsMap});

  @GET("{path}")
  Future<DocumentGetResp> getDocumentFromURL(
      {@Path("path") required String path});

  @GET("fos/api/v1/leads/search")
  Future<LeadSearchResponse> getSearchData({
    @Query("searchTerm") required String searchTerm,
  });

  @GET("customer/api/v1/customers/{customerId}")
  Future<CustomerDetailsResp> getCustomerDetails(
      {@Path("customerId") required String customerId});

  @POST("fos/api/v1/customer/{customerId}/cpv")
  Future<AddressVerificationResp> verifyCustomerAddress(
      {@Path("customerId") required String customerId,
      @Body() required CpvReqModel customerDetailsMap});

  @GET("fos/api/v1/users/{userId}")
  Future<UserSearchResp> searchForSAPID(
      {@Path("userId") required String userId});

  @GET("loan/api/v1/applications/{applicationId}/status")
  Future<LoanStatusResponse> getLoanStageStatus(
      {@Path("applicationId") required String applicationId});

  @POST("offer/api/v2/executeBre")
  Future<ExecuteBreOfferResp> executeBre(
      {@Query("applicationId") required String applicationId,
      @Query("offerId") required String offerId});

  @POST("fos/api/v1/rcLimit")
  Future<RCLimitStatusResponse> getRCLimitStatus(
      {@Body() required RCLimitStatusRequest rcLimitStatusRequest});

  @POST("fos/api/v2/accordions/{applicationId}/saveAccordions")
  Future<SaveAccordionStatusRes> saveAccordionStatus({
    @Path("applicationId") required String applicationId,
    @Body() required SaveAccordionCheckReq saveAccordionCheckReq,
  });

  @POST("fos/api/v1/sanction/qde2/proceed")
  Future<ResetAccordionCheckResModel> resetAccordionCheck(
      {@Body() required ResetAccordionCheckReqModel resetAccordionCheckReq});

  @POST("consent/api/v1/mnrl/mobileNumber-verify")
  Future<VerifyMobileNumberResp> verifyMobileNumberApi(
      @Body() Map<String, dynamic> verifyMobileMap,
      @Query("applicantId")  String applicantId,
      );
}
