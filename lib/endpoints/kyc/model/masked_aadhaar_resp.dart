import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "masked_aadhaar_resp.g.dart";

@JsonSerializable()
class MaskedAadhaarResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late MaskedAadhaarData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  MaskedAadhaarResp({required this.status, this.data, this.errorResponse});

  factory MaskedAadhaarResp.fromJson(Map<String, dynamic> json) =>
      _$MaskedAadhaarRespFromJson(json);

  Map<String, dynamic> toJson() => _$MaskedAadhaarRespToJson(this);
}

@JsonSerializable()
class MaskedAadhaarData {
  @JsonKey(name: "maskedDocUrl")
  String maskedDocUrl;

  MaskedAadhaarData({required this.maskedDocUrl});

  factory MaskedAadhaarData.fromJson(Map<String, dynamic> json) =>
      _$MaskedAadhaarDataFromJson(json);

  Map<String, dynamic> toJson() => _$MaskedAadhaarDataToJson(this);
}
