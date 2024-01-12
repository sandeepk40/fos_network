import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/case_history_resp.dart";

part "case_history_api.g.dart";

@RestApi()
abstract class CaseHistoryApi {
  factory CaseHistoryApi(Dio dio) = _CaseHistoryApi;

  @GET("{path}")
  Future<CaseHistortyResp> fetchCaseHistory(
      {@Path("path") required String path});
}
