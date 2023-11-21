import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/document_checklist_response.dart";
import "models/document_download_response.dart";
import "models/document_upload_request.dart";
import "models/document_upload_response.dart";

part "document_api.g.dart";

@RestApi()
abstract class DocumentApi {
  factory DocumentApi(Dio dio) = _DocumentApi;

  @POST("offer/api/v1/document/upload")
  Future<DocumentUploadResponse> uploadFile(
      @Body() DocumentUploadRequest imageUploadRequest);

  @GET("customer/api/v1/documents/{documentId}")
  Future<DocumentDownloadResponse> downloadFile(
      {@Path("documentId") required String documentId});

  //TODO: WIP pegasus - endpoint and request pending
  @GET("call to doc service")
  Future<DocumentCheckListResponse> fetchDocumentCheckList();
}
