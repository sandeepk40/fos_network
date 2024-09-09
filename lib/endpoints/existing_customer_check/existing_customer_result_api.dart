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
  Future<ExistingCustomerResultResp> getExitingCustomerResultData({
    @Path("isApplicant") required bool isApplicant,
    @Query("customerId") required List<String> customerId,
    @Query("engineNO") required String engineNO,
    @Path("proofOfIdentity") required String proofOfIdentity,
    @Query("registrationNo") required String registrationNo,
    @Query("proofOfAddress") required String proofOfAddress,
    @Query("vehicleSerialNo") required String vehicleSerialNo,
    @Query("chassisNO") required String chassisNO,
    @Query("mobileNo") required String mobileNo,
    @Query("contractNo") required String contractNo,
  });

  // @POST("customer/api/v1/ecc/customer-card")
  // Future<ExistingCustomerCheckSaveResp> saveNewExistingCustomerCheck(
  //     {@Body()
  //         required ExistingCustomerCheckSaveRequest
  //             newExistingCustomerCheckReq});
}
