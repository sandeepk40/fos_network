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
  FileUploadResponse(
      {required this.status,
        required this.data,
        this.errorCode = "",
        this.errorResponse});
  factory FileUploadResponse.fromJson(Map<String, dynamic> json) {
    if (json.containsKey("errorMessages")) {
      return _$FileUploadResponseFromJson(json);
    } else if (json.containsKey("errorResponse")) {
      final errorResponseJson = json["errorResponse"];
      json["errorMessages"] = errorResponseJson;
      return _$FileUploadResponseFromJson(json);
    }
    return _$FileUploadResponseFromJson(json);
  }
  Map<String, dynamic> toJson() => _$FileUploadResponseToJson(this);
}









