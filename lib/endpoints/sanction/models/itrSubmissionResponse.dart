import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
part "itrSubmissionResponse.g.dart";
@JsonSerializable()
class ItrSubmissionResponse{
  @JsonKey(name: "success")
  bool? success;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "transactionId")
  String? transactionId;
  @JsonKey(name: "url")
  String? url;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ItrSubmissionResponse({required this.success, this.transactionId, this.url, this.status, this.errorResponse});

  factory ItrSubmissionResponse.fromJson(Map<String, dynamic> json) =>
      _$ItrSubmissionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ItrSubmissionResponseToJson(this);
}