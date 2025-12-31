import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "package:retrofit/retrofit.dart";

import "models/delete_epdf_documents_res.dart";
import "models/dmsdocumentrequest.dart";
import "models/dmsdocumentresponse.dart";
import "models/document_checklist_response.dart";
import "models/document_defer_response.dart";
import "models/document_download_response.dart";
import "models/document_rename_and_delete_request.dart";
import "models/document_rename_and_delete_response.dart";
import "models/document_upload_proceed_request.dart";
import "models/document_upload_proceed_response.dart";
import "models/file_update_request.dart";
import "models/file_update_response.dart";
import "models/file_upload_request.dart";
import "models/file_upload_response.dart";
import "models/loan_status_response.dart";
import "models/mandatory_docs_upload_status_req.dart";
import "models/mandatory_docs_upload_status_res.dart";
import "models/mandatory_documents_response.dart";

part "document_api.g.dart";

@RestApi()
abstract class DocumentApi {
  factory DocumentApi(Dio dio) = _DocumentApi;

  // @GET("customer/api/v1/documents/{documentId}")
  // Future<DocumentDownloadResponse> downloadFile(
  //     {@Path("documentId") required String documentId});

  @GET("document/api/v1/documents/{documentId}/download")
  Future<DocumentDownloadResponse> genericDownloadFile({
    @Path("documentId") required String documentId,
  });

  @POST("getDocumentJSON")
  Future<DmsDocumentResponse?> getDocumentFileFromDMS({
    @Body() required DmsDocumentRequest fetchDocumentRequest,
  });

  @GET(
      "document/api/v1/documents?leadId={leadId}&applicationNo={applicationId}&customerId={customerId}&isPersonaWiseFetchDoc={isPersonaWiseFetchDoc}")
  Future<DocumentCheckListResponse> fetchDocumentCheckList({
    @Path("leadId") required String leadId,
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
    @Path("isPersonaWiseFetchDoc") bool isPersonaWiseFetchDoc = true,
  });

  @GET("loan/api/v1/applications/{applicationId}/status")
  Future<LoanStatusResponse> getLoanStageStatus(
      {@Path("applicationId") required String applicationId});

  @POST("document/api/v1/documents/upload")
  Future<FileUploadResponse> uploadDocument(
      @Body() FileUploadRequest uploadRequest);

  @POST("document/api/v1/documents/{documentId}/delete")
  Future<FileUploadResponse> deleteDocument(@Path("documentId") documentId);

  @POST("fos/api/v2/doc-upload/proceed")
  Future<DocumentUploadProceedResponse> docUploadProceed(
      @Body() DocumentUploadProceedRequest uploadRequest);

  @POST("fos/api/v1/documents")
  Future<DocumentRenameAndDeleteResponse> documentRenameAndDelete(
      @Body() DocumentRenameAndDeleteRequest request);

  @GET("document/api/v2/lead/{leadId}/defer-docs?customerId={customerId}")
  Future<DocumentDeferResponse> getDeferDocument({
    @Path("leadId") required String leadId,
    @Path("customerId") required String customerId,
  });

  @POST("document/api/v1/documents/{documentId}")
  Future<FileUpdateResponse> updateDocument(
      @Path("documentId") String documentId,
      @Body() FileUpdateRequest renameRequest);

  @GET(
      "fos/api/v1/mandatory-docs?applicationId={applicationId}&customerId={customerId}&leadId={leadId}")
  Future<MandatoryDocumentsResponse> getMandatoryDocuments({
    @Path("applicationId") required String applicationId,
    @Path("customerId") required String customerId,
    @Path("leadId") required String leadId,
  });

  @GET(
      "fos/api/v2/mandatory-docs?applicationId={applicationId}&verticalCode={verticalCode}&contractType={contractType}&customerType={customerType}&applicantId={applicantId}&assetSegment={assetSegment}")
  Future<MandatoryDocumentsResponse> getMandatoryDocumentsCheckList({
    @Path("applicationId") required String applicationId,
    @Path("verticalCode") required String verticalCode,
    @Path("contractType") required String contractType,
    @Path("customerType") required String customerType,
    @Path("applicantId") required String applicantId,
    @Path("assetSegment") required String assetSegment,
  });

  @POST(
      "customer/api/v1/perfios/epdf/delete?customerId={customerId}&epdfType={epdfType}")
  Future<DeleteEpdfDocumentsRes> deletePerfiosEpdfDocuments({
    @Path("customerId") required String customerId,
    @Path("epdfType") required String epdfType,
  });

  @POST("fos/api/v1/doc-upload/status")
  Future<MandatoryDocsUploadStatusRes> mandatoryDocsUploadStatus(
      @Body() MandatoryDocsUploadStatusReq mandatoryDocsUploadStatusReq);
}
