import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "kyc_verification_response.g.dart";

@JsonSerializable()
class KycVerificationResponse {
  @JsonKey(name: "status")
  String? status;

  @JsonKey(name: "data")
  KycVerificationData? data;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  KycVerificationResponse({this.status, this.data});

  KycVerificationResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null
        ? new KycVerificationData.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

@JsonSerializable()
class KycVerificationData {
  @JsonKey(name: "message")
  String? message;

  @JsonKey(name: "status")
  String? status;

  KycVerificationData({this.message, this.status});

  KycVerificationData.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}
