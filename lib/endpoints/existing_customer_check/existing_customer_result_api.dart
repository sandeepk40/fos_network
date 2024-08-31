import "package:dio/dio.dart";
import "package:network/endpoints/existing_customer_check/models/existing_customer_result_resp.dart";
import "package:retrofit/retrofit.dart";

part "existing_customer_result_api.g.dart";

@RestApi()
abstract class ExistingCustomerResultApi {
  factory ExistingCustomerResultApi(Dio dio) = _ExistingCustomerResultApi;

  @GET("backoffice/api/v1/ecc/get-data")
  Future<ExistingCustomerResultResp> getExitingCustomerResultData({
    @Query("customerId") required String customerId,
    @Query("mobileNo") required String mobileNo,
});
}



