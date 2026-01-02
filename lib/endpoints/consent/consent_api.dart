import "package:dio/dio.dart";
import "package:retrofit/error_logger.dart";
import "package:retrofit/http.dart";

import "models/consent_link_resp.dart";
import "models/consent_manual_resp.dart";
import "models/get_document_from_url_resp.dart";
import "models/verify_mobile_number_resp.dart";

part "consent_api.g.dart";

@RestApi()
abstract class ConsentApi {
  factory ConsentApi(Dio dio) = _ConsentApi;

  @POST("fos/api/v1/consent")
  Future<ConsentLinkResp> sendConsentLink(
      @Body() Map<String, dynamic> consentDetailsMap);

  @POST("fos/api/v1/manual-consent")
  Future<ConsentManualResp> sendConsentManual(
      @Body() Map<String, dynamic> consentDetailsMap);

  @GET("{path}")
  Future<GetUploadedDocumentResp> getManualForm(
      {@Path("path") required String path});

}
