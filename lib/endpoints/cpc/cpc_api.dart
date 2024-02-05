import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/add_comments_resp.dart";
import "models/cpc_remarks_resp.dart";
import "models/sentback_comments_req.dart";

part "cpc_api.g.dart";

@RestApi()
abstract class CPCApi {
  factory CPCApi(Dio dio) = _CPCApi;

  @GET("{path}")
  Future<CPCRemarksResp> getCPCRemarks({@Path("path") required String path});

  @GET("{path}")
  Future<UWCommentsResp> getUWComments({@Path("path") required String path});

  @POST("backoffice/api/v1/applications/{applicationId}/comments")
  Future<AddCommentsResp> postSentBackComments(
      {@Path("applicationId") required String applicationId,
      @Body() required SentbackCommentsReq commentsBody});
}
