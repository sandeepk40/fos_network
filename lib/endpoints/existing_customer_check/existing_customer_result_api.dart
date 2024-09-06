import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

// import "models/existing_customer_check_save_req.dart";
// import "models/existing_customer_check_save_resp.dart";
import "models/existing_customer_result_resp.dart";

part "existing_customer_result_api.g.dart";

@RestApi()
abstract class ExistingCustomerResultApi {
  factory ExistingCustomerResultApi(Dio dio) = _ExistingCustomerResultApi;

  @GET("backoffice/api/v1/ecc/get-data")
  Future<ExistingCustomerResultResp> getExitingCustomerResultData();

  // @POST("customer/api/v1/ecc/customer-card")
  // Future<ExistingCustomerCheckSaveResp> saveNewExistingCustomerCheck(
  //     {@Body()
  //         required ExistingCustomerCheckSaveRequest
  //             newExistingCustomerCheckReq});
}
