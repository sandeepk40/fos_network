import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "model/aml_report_resp.dart";


part "report_api.g.dart";


@RestApi()
abstract class ReportApi {

  factory ReportApi(Dio dio) = _ReportApi;

  @GET("{path}")
  Future<AMLReportResp> fetchAMLReport({@Path("path") required String path});
}
