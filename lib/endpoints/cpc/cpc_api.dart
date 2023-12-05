import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/cpc_remarks_resp.dart";

part "cpc_api.g.dart";

@RestApi()
abstract class CPCApi {
  factory CPCApi(Dio dio) = _CPCApi;

  @GET("{path}")
  Future<CPCRemarksResp> getCPCRemarks(
      {@Path("path") required String path});
}