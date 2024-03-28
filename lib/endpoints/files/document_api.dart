import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/document_checklist_response.dart";
import "models/document_defer_response.dart";
import "models/document_download_response.dart";
import "models/document_upload_customer_request.dart";
import "models/document_upload_offer_request.dart";
import "models/document_upload_proceed_request.dart";
import "models/document_upload_response.dart";
import "models/file_rename_request.dart";
import "models/file_rename_response.dart";
import "models/file_upload_request.dart";
import "models/file_upload_response.dart";
import "models/loan_status_response.dart";
import "models/mandatory_documents_response.dart";

part "document_api.g.dart";

@RestApi()
abstract class DocumentApi {
  factory DocumentApi(Dio dio) = _DocumentApi;

  @POST("offer/api/v1/document/upload")
  Future<DocumentUploadResponse> uploadFileForOffersData(
      @Body() DocumentUploadOfferRequest imageUploadRequest);

  @POST("customer/api/v1/documents/upload")
  Future<DocumentUploadResponse> uploadFileForCustomerData(
      @Body() DocumentUploadCustomerRequest imageUploadRequest);

  @GET("customer/api/v1/documents/{documentId}")
  Future<DocumentDownloadResponse> downloadFile(
      {@Path("documentId") required String documentId});

  @GET("document/api/v1/documents/{documentId}/download")
  Future<DocumentDownloadResponse> genericDownloadFile(
      {@Path("documentId") required String documentId});

  @GET(
      "document/api/v1/documents?leadId={leadId}&applicationNo={applicationId}&customerId={customerId}")
  Future<DocumentCheckListResponse> fetchDocumentCheckList({
    @Path("leadId") required String leadId,
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
  });

  @GET("loan/api/v1/applications/{applicationId}/status")
  Future<LoanStatusResponse> getLoanStageStatus(
      {@Path("applicationId") required String applicationId});

  @POST("document/api/v1/documents/upload")
  Future<FileUploadResponse> uploadDocument(
      @Body() FileUploadRequest uploadRequest);

  @POST("document/api/v1/documents/{documentId}/delete")
  Future<FileUploadResponse> deleteDocument(@Path("documentId") documentId);

  @POST("fos/api/v1/post-sanction/doc-upload/proceed")
  Future<FileUploadResponse> docUploadProceed(
      @Body() DocumentUploadProceedRequest uploadRequest);

  @GET("document/api/v1/lead/{leadId}/defer-docs")
  Future<DocumentDeferResponse> getDeferDocument(
      {@Path("leadId") required String leadId});

  @POST("document/api/v1/documents/{documentId}")
  Future<FileRenameResponse> updateDocument(
      @Path("documentId") String documentId,
      @Body() FileRenameRequest renameRequest);

  @GET(
      "fos/api/v1/mandatory-docs?applicationId={applicationId}&customerId={customerId}&leadId={leadId}")
  Future<MandatoryDocumentsResponse> getMandatoryDocuments({
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
    @Path("leadId") required String leadId,
  });
}
