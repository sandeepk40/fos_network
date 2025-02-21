import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/existing_customer_check_save_req.dart";
import "models/existing_customer_check_save_resp.dart";
import "models/existing_customer_result_resp.dart";
import "models/parent_contract_detail_resp.dart";

part "existing_customer_result_api.g.dart";

@RestApi()
abstract class ExistingCustomerResultApi {
  factory ExistingCustomerResultApi(Dio dio) = _ExistingCustomerResultApi;

  @GET("backoffice/api/v1/ecc/get-data")
  Future<ExistingCustomerResultResp> getExitingCustomerResultData({
    @Query("isApplicant") required bool isApplicant,
    @Query("customerId[]") List<String>? customerId,
    @Query("engineNO") String? engineNO,
    @Query("proofOfIdentity") String? proofOfIdentity,
    @Query("registrationNo") String? registrationNo,
    @Query("proofOfAddress") String? proofOfAddress,
    @Query("vehicleSerialNo") String? vehicleSerialNo,
    @Query("chassisNO") String? chassisNO,
    @Query("mobileNo") String? mobileNo,
    @Query("contractNo") String? contractNo,
    @Query("leadId") String? leadId,
  });

  @POST("customer/api/v1/ecc/customer-card")
  Future<ExistingCustomerCheckSaveResp> saveNewExistingCustomerCheck(
      {@Body()
          required ExistingCustomerCheckSaveRequest
              newExistingCustomerCheckReq});

  @GET("fos/api/v1/ecc/parent-contract-details")
  Future<ParentContractDetailResp> getParentContractDetails({
    @Query("contractNo") String? contractNo,
  });
}
