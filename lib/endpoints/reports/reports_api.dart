import "package:dio/dio.dart";
import "package:network/endpoints/kyc/model/biometric_report_response.dart";
import "package:network/endpoints/reports/models/ckyc_document_resp.dart";
import "package:retrofit/retrofit.dart";

import "../leads/models/dedupe_details_resp.dart";
import "models/aml_report_resp.dart";
import "models/bureau_report_resp.dart";
import "models/ckyc_report_resp.dart";
import "models/cpv/cpv_report_resp.dart";
import "models/current_address/current_address_report_resp.dart";
import "models/fcu_status_report_resp.dart";
import "models/mas_report_resp.dart";
import "models/mkyc/mkyc_report_resp.dart";
import "models/mkyc/pan_report_resp.dart";
import "models/mls_report_resp.dart";
import "models/pennydrop_report_resp.dart";
import "models/repayment_report_resp.dart";
import "models/reports_resp.dart";
import "models/vahan_report_resp.dart";

part "reports_api.g.dart";

@RestApi()
abstract class ReportsApi {
  factory ReportsApi(Dio dio) = _ReportsApi;

  @GET("{path}")
  Future<DedupeDetailsRespV1> getDedupeReport(
      {@Path("path") required String path});

  @GET("fos/api/v1/reports")
  Future<ReportsResp> fetchReports(
      {@Query("applicationId") required String applicationId});

  @GET("fos/api/v2/reports")
  Future<ReportsResp> fetchReportsV2(
      {@Query("applicationId") required String applicationId});

  @GET("{path}")
  Future<BureauReportResponse> fetchBureauReport(
      {@Path("path") required String path});

  @GET("{path}")
  Future<MKYCReportResp> fetchMKYCReport({@Path("path") required String path});

  @GET("{path}")
  Future<CKYCReportsResp> fetchCKYCReport({@Path("path") required String path});

  @GET("{path}")
  Future<BiometricResponse> fetchBiometricReport({@Path("path") required String path});

  @GET("{path}")
  Future<CurrentAddressProofReportResp> fetchCurrentAddressProofReport({
    @Path("path") required String path,
  });

  @GET("{path}")
  Future<AMLReportResp> fetchAMLReport({@Path("path") required String path});

  @GET("{path}")
  Future<CPVReportResp> fetchCPVReport({@Path("path") required String path});

  @GET("{path}")
  Future<MASReportResponse> fetchMASReport(
      {@Path("path") required String path});

  @GET("{path}")
  Future<MLSReportResponse> fetchMLSReport(
      {@Path("path") required String path});

  @GET("{path}")
  Future<RepaymentReportResponse> fetchRepaymentReport(
      {@Path("path") required String path});

  @GET("{path}")
  Future<PANReportResp> fetchPANReport({@Path("path") required String path});

  @GET("{path}")
  Future<PennydropReportResponse> fetchPennydropReport(
      {@Path("path") required String path});

 @GET("{path}")
  Future<FcuStatusReportResp> fetchFCUStatusReport(
      {@Path("path") required String path});

  @GET("{path}")
  Future<CKYCDocumentsResp> fetchDocument(
      {@Path("path") required String path,
      @Header("userId") required String userId});

  @GET("{path}")
  Future<VahanReportResponse> fetchVahanReportOneReport(
      {@Path("path") required String path});
}

