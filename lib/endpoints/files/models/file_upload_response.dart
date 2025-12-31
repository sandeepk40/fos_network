import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";
part "file_upload_response.g.dart";

@JsonSerializable()
class FileUploadResponse {
  @JsonKey(name: "status")
  late String status;
  @JsonKey(name: "errorCode")
  late String? errorCode;
  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;
  @JsonKey(name: "data")
  String? data;
  //Added for returning GCP Id
  String? gcpId;

  FileUploadResponse(
      {required this.status,
      required this.data,
      this.errorCode = "",
      this.errorResponse});

  factory FileUploadResponse.fromJson(Map<String, dynamic> json) {
    var mutableJson = Map<String, dynamic>.from(json);
    if (mutableJson.containsKey("errorMessages")) {
      return _$FileUploadResponseFromJson(mutableJson);
    } else if (mutableJson.containsKey("errorResponse")) {
      final errorResponseJson = mutableJson["errorResponse"];
      mutableJson["errorMessages"] = errorResponseJson;
      return _$FileUploadResponseFromJson(mutableJson);
    }
    return _$FileUploadResponseFromJson(mutableJson);
  }

  Map<String, dynamic> toJson() => _$FileUploadResponseToJson(this);
}
