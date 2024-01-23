import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../leads/models/dedupe_details_resp.dart";
import "../leads/models/reports_resp.dart";
import "model/aml_report_resp.dart";
import "models/bureau_report_resp.dart";
import "models/cpv/cpv_report_resp.dart";

part "reports_api.g.dart";

@RestApi()
abstract class ReportsApi {
  factory ReportsApi(Dio dio) = _ReportsApi;

  @GET("{path}")
  Future<DedupeDetailsResp> getDedupeReport(
      {@Path("path") required String path});

  @GET("fos/api/v1/reports")
  Future<ReportsResp> fetchReports(
      {@Query("applicationId") required String applicationId});

  @GET("{path}")
  Future<BureauReportResponse> getBureauReport(
      {@Path("path") required String path});

  @GET("{path}")
  Future<AMLReportResp> fetchAMLReport({@Path("path") required String path});

  @GET("{path}")
  Future<CPVReportResp> fetchCPVReport({@Path("path") required String path});
}
