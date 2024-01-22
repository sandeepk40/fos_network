import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../leads/models/dedupe_details_resp.dart";

part "reports_api.g.dart";

@RestApi()
abstract class ReportsApi {
  factory ReportsApi(Dio dio) = _ReportsApi;

  @GET("{path}")
  Future<DedupeDetailsResp> getDedupeReport(
      {@Path("path") required String path});
}
