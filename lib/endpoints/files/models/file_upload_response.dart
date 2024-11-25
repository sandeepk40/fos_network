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
  ///TODO:SUSHMITA-- need to confirm key
  @JsonKey(name: "isDeferralsDeviationsPresent")
  bool? isDeferralsDeviationsPresent;
  FileUploadResponse(
      {required this.status,
        required this.data,
        this.errorCode = "",
        this.errorResponse,
        this.isDeferralsDeviationsPresent});

  factory FileUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$FileUploadResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FileUploadResponseToJson(this);
}
