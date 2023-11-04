import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../common/accordion_save_resp.dart";
import "../common/document_get_resq.dart";
import "models/address_verification_resp.dart";
import "models/applications_resp.dart";
import "models/asset_details_req.dart";
import "models/asset_details_resp.dart";
import "models/customer_detail_resp.dart";
import "models/dedupe_details_resp.dart";
import "models/lead_resp.dart";
import "models/leads_resp.dart";
import "models/registration_req.dart";
import "models/registration_resp.dart";
import "models/sanction_details_resp.dart";
import "models/secondary_applicant/create_customer_req.dart";
import "models/secondary_applicant/create_customer_resp.dart";
import "models/secondary_applicant/delete_customer_resp.dart";
import "models/withdraw/withdraw_req.dart";
import "models/withdraw/withdraw_resp.dart";

part "leads_api.g.dart";

@RestApi()
abstract class LeadsApi {
  factory LeadsApi(Dio dio) = _LeadsApi;

  @GET("lead/api/v1/leads")
  Future<LeadsResp> fetchLeads();

  @GET("fos/api/v1/leads")
  Future<ApplicationsResp> fetchApplicationLists(
      {@Query("userId") required String userId});

  @GET("fos/api/v1/leads/{leadId}")
  Future<LeadResp> fetchLeadWithId(
      {@Path("leadId") required String leadId,
      @Query("mobileNumber") required String mobileNumber});

  @GET("fos/api/v1/sdui/leads/{leadId}/applicants/{applicantId}")
  Future<LeadResp> serverDrivenConsent(
      {@Path("leadId") required String leadId,
      @Query("applicantType") required String applicantType,
      @Path("applicantId") required String applicantId});

  @POST("fos/api/v1/device")
  Future<RegistrationResp> registerDevice(
      @Body() RegistrationReq registrationReq);

  @POST("fos/api/v1/leads/{leadId}/withdraw")
  Future<WithdrawResp> withdraw(
      @Path("leadId") String leadId, @Body() WithdrawReq withdrawReq);

  @POST("{path}")
  Future<AccordionSaveResp> saveAccordion(
      {@Path("path") required String path,
      @Body() required Map<String, dynamic> accordionDetailsMap});

  @POST("lead/api/v1/leads/{leadId}/applicants")
  Future<CreateCustomerResp> createSecondaryApplicant(
      {@Path("leadId") required String leadId,
      @Body() required CreateCustomerReq customerReq});

  @POST("fos/api/v1/leads/{leadId}/applicants/{applicantId}/delete")
  Future<DeleteCustomerResp> deleteSecondaryApplicant(
      {@Path("leadId") required String leadId,
      @Path("applicantId") required String applicantId});

  @GET("fos/api/v1/bre/dedupe/{customerId}")
  Future<DedupeDetailsResp> getDedubeDetails(
      {@Path("customerId") required String customerId});

  @POST("loan/api/v1/application/{applicationId}/asset")
  Future<AssetDetailsResp> saveAssetDetails(
      @Path("applicationId") String applicationId,
      @Body() AssetDetailsReq assetDetailsReq);

  @POST("api/v1/l2d/sanction/{leadId}")
  Future<SanctionDetailsResp> sendSanctionDetails(
      {@Path("leadId") required String leadId,
      @Body() required Map<String, dynamic> sanctionDetailsMap});

  @GET("{path}")
  Future<DocumentGetResp> getDocumentFromURL(
      {@Path("path") required String path});

  @GET("customer/api/v1/customers/{customerId}")
  Future<CustomerDetailsResp> getCustomerDetails(
      {@Path("customerId") required String customerId});

  @POST("customer/api/v1/customer/{customerId}/cpv")
  Future<AddressVerificationResp> verifyCustomerAddress(
      {@Path("customerId") required String customerId,
      @Body() required Data customerDetailsMap});
}
