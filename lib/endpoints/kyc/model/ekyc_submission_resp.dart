import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "ekyc_submission_resp.g.dart";

@JsonSerializable()
class EkycSubmissionResp {
  final String? status;
  @JsonKey(fromJson: _parseData)
  final EkycSubmissionData? data;
  final String? message;
  final ErrorResponse? errorResponse;

  EkycSubmissionResp({
    this.status,
    this.data,
    this.message,
    this.errorResponse,
  });

  static EkycSubmissionData? _parseData(dynamic value) {
    if (value == null) return null;
    if (value is String) {
      // For success responses where data is just a string message
      return null;
    }
    if (value is Map<String, dynamic>) {
      return EkycSubmissionData.fromJson(value);
    }
    return null;
  }

  factory EkycSubmissionResp.fromJson(Map<String, dynamic> json) =>
      _$EkycSubmissionRespFromJson(json);

  Map<String, dynamic> toJson() => _$EkycSubmissionRespToJson(this);
}

@JsonSerializable()
class EkycSubmissionData {
  final String? transactionId;
  final String? kycStatus;
  final String? submissionId;
  final bool? success;

  EkycSubmissionData({
    this.transactionId,
    this.kycStatus,
    this.submissionId,
    this.success,
  });

  factory EkycSubmissionData.fromJson(Map<String, dynamic> json) =>
      _$EkycSubmissionDataFromJson(json);

  Map<String, dynamic> toJson() => _$EkycSubmissionDataToJson(this);
}