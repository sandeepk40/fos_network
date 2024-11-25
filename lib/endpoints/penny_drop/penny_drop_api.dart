import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/penny_drop_request.dart";
import "models/penny_drop_response.dart";

part "penny_drop_api.g.dart";

@RestApi()
abstract class PennyDropAPI {
  factory PennyDropAPI(Dio dio) = _PennyDropAPI;

  @POST("loan/api/v1/applications/{applicationId}/account-verification")
  Future<PennyDropResponse> accountVerification({
    @Path("applicationId") required String applicationId,
    @Body() required PennyDropRequest pennyDropRequest,
  });
}
