import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../common/document_get_resq.dart";
import "models/disbursement_basic_resp.dart";
import "models/mandate_proceed_req.dart";
import "models/mandate_resp.dart";
import "models/save_dde_response.dart";

part "post_sanction_api.g.dart";

@RestApi()
abstract class PostSanctionAPI {
  factory PostSanctionAPI(Dio dio) = _PostSanctionAPI;

  @POST("backoffice/api/v1/generate-documents")
  Future<DisbursementBasicResp> generateDocuments(
      {@Body() required Map<String, dynamic> data});

  @GET("backoffice/api/v1/documents/{path}")
  Future<DocumentGetResp> getDocumentFromURL(
      {@Path("path") required String path});

  @POST("backoffice/api/v1/initiate-e-stamp")
  Future<DisbursementBasicResp> initiateEStamp(
      {@Body() required Map<String, dynamic> data});

  @POST("backoffice/api/v1/initiate-e-sign")
  Future<DisbursementBasicResp> initiateESign(
      {@Body() required Map<String, dynamic> data});

  @POST("backoffice/api/v1/initiate-mandate")
  Future<MandateResp> initiateMandate(
      {@Body() required Map<String, dynamic> data});

  @POST("backoffice/api/v1/{applicationId}/disbursement/proceed")
  Future<void> proceed({@Path("applicationId") required String applicationId});

  @POST("backoffice/api/v1/disbursement/mandate/proceed")
  Future<DisbursementBasicResp> mandateProceed(
      {@Body() required MandateProceedReq mandateProceedReq});

  @POST("fos/api/v1/post-sanction/dde/proceed")
  Future<SaveDDEResponse> saveDDEDetails(
      {@Body() required Map<String, dynamic> data});
}
