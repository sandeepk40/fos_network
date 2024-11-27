import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/deferrals_deviations_resp.dart";

part "deferrals_deviations_api.g.dart";

@RestApi()
abstract class DeferralsDeviationsAPI {
  factory DeferralsDeviationsAPI(Dio dio) = _DeferralsDeviationsAPI;

  @GET("fos/api/v1/documents/{applicationId}/fetch-deviation-deferral")
  Future<DeferralsDeviationsResp> fetchDeferralsDeviations(
      {@Path("applicationId") required String applicationId});
}
