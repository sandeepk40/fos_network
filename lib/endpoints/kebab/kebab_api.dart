import "package:dio/dio.dart";
import "package:network/endpoints/kebab/kebab_enable_disable_resp.dart";
import "package:retrofit/http.dart";

part "kebab_api.g.dart";

@RestApi()
abstract class KebabApi {
  factory KebabApi(Dio dio) = _KebabApi;

  @POST("fos/api/v1/applications/{applicationId}") //Dummy Url
  Future<KebabEnableDisableResp> getKebabResponse({
    @Path("applicationId") String? applicationId,
    @Query("stage") required String stage,
  });
}
