import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../leads/models/change_request_resp.dart";
import "../leads/models/dedupe_details_resp.dart";
import "../leads/models/no_offer_req.dart";
import "../leads/models/no_offer_resp.dart";
import "../sanction/models/sanction_check_api_req.dart";
import "models/deviations_and_conditions/deviations_resp.dart";
import "models/insurance_add_ons/mls_get_resp.dart";
import "models/insurance_add_ons/mls_req.dart";
import "models/insurance_add_ons/mls_resp.dart";
import "models/probable_match/selected_matches_request.dart";
import "models/probable_match/selected_matches_response.dart";
import "models/repayment/generate_repayment_schedule_req.dart";
import "models/repayment/generate_repayment_schedule_resp.dart";
import "models/repayment/repayment_resp.dart";
import "models/sanction_offer_proceed_api_req.dart";

part "sanction_api.g.dart";

@RestApi()
abstract class SanctionApi {
  factory SanctionApi(Dio dio) = _SanctionApi;

  @POST("fos/api/v1/sanction")
  Future<DedupeDetailsResp> sendSactionCheck(
      @Body() SanctionCheckDetailsReq sanctionCheckDetailsReq);

  @POST("fos/api/v1/applications/{applicationId}/offers/{offerId}")
  Future<ChangeRequestResp> changeRequest(
      @Path("offerId") String offerId,
      @Path("applicationId") String applicationId,
      @Body() Map<String, dynamic> changeRequest);

  @POST("offer/api/v1/offers/{offerId}/insurance")
  Future<MlsResp> saveMlsFormData(
      {@Path("offerId") required String offerId,
      @Body() required MlsReq mlsReq});

  @GET("offer/api/v1/offers/{offerId}/insurance")
  Future<MlsGetResp> getMlsFormData({@Path("offerId") required String offerId});

  @POST("offer/api/v1/offers/{offerId}/repayment")
  Future<RepaymentResp> getRepaymentData(
      {@Path("offerId") required String offerId});

  @POST("fos/api/v1/no-offer/proceed")
  Future<NoOfferResp> noOfferRequest({@Body() required NoOfferReq noOfferReq});

  @POST("fos/api/v1/offer/proceed")
  Future<DedupeDetailsResp> selectOfferRequest(
      {@Body() required OfferSelectReq selectReq});

  @POST("customer/api/v1/customers/{customerId}/dedupe/selectedMatches")
  Future<SelectedMatchesResponse> updateSelectedMatchesForProbableMatches(
      {@Path("customerId") required String customerId,
      @Body() required SelectedMatchesRequest selectedMatchesRequest});

  @POST("/api/v1/offers/{offerId}/repayment-schedule/generate")
  Future<GenerateRepaymentScheduleResp> generateRepaymentSchedule(
      {@Path("offerId")
          required String offerId,
      @Body()
          required GenerateRepaymentScheduleReq generateRepaymentScheduleReq});

  @GET("")
  Future<DeviationResp> getDeviation(
      {@Path("offerId") required String offerId});
}
