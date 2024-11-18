import "package:dio/dio.dart";
import "package:network/endpoints/kebab/kebab_enable_disable_resp.dart";
import "package:retrofit/retrofit.dart";

part "kebab_api.g.dart";

@RestApi()
abstract class KebabApi {
  factory KebabApi(Dio dio) = _KebabApi;

  @GET("fos/api/v1/kebabMenu")
  Future<ApiResponse> getKebabResponse({
    @Query("leadId") required String leadId,
    @Query("stage") required String stage,
  });
}
