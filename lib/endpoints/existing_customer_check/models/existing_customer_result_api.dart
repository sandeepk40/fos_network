import "package:dio/dio.dart";
import "package:network/endpoints/existing_customer_check/models/existing_customer_result_req.dart";
import "package:network/endpoints/existing_customer_check/models/existing_customer_result_resp.dart";
import "package:retrofit/retrofit.dart";

part "existing_customer_result_api.g.dart";

@RestApi()
abstract class ExistingCustomerResultApi {
 factory ExistingCustomerResultApi(Dio dio) = _ExistingCustomerResultApi;

  @GET("services/v1/get_data")
  Future<ExistingCustomerResultResp> getExitingCustomerResultData(
);
}


