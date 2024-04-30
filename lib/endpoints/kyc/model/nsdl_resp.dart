import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "nsdl_resp.g.dart";

@JsonSerializable()
class NsdlResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  NsdlData? data;

  NsdlResp({
    required this.status,
    this.errorCode = "",
    this.errorResponse,
    this.data,
  });

  factory NsdlResp.fromJson(Map<String, dynamic> json) =>
      _$NsdlRespFromJson(json);

  Map<String, dynamic> toJson() => _$NsdlRespToJson(this);
}

@JsonSerializable()
class NsdlData {
  @JsonKey(name: "panVerifyStatus")
  final String? panVerifyStatus;

  @JsonKey(name: "fullName")
  late String? fullName;

  @JsonKey(name: "dob")
  late String? dob;

  @JsonKey(name: "key")
  late String? key;

  @JsonKey(name: "message")
  late String? message;

  NsdlData({
    this.panVerifyStatus,
    this.fullName,
    this.dob,
    this.key,
    this.message,
  });

  factory NsdlData.fromJson(Map<String, dynamic> json) =>
      _$NsdlDataFromJson(json);

  Map<String, dynamic> toJson() => _$NsdlDataToJson(this);

  PanVerifyStatus get panStatus {
    try {
      if (panVerifyStatus != null) {
        return PanVerifyStatus.values.byName(panVerifyStatus ?? "");
      } else if (key != null) {
        return PanVerifyStatus.values.byName(key ?? "");
      } else {
        return PanVerifyStatus.invalid;
      }
    } catch (_) {
      return PanVerifyStatus.invalid;
    }
  }

  bool get panExistingValidNameMatched => [
        PanVerifyStatus.successful,
        panStatus == PanVerifyStatus.SUCCESSFUL
      ].contains(panStatus);

  bool get panExistingValidNameNotMatched =>
      [PanVerifyStatus.mismatch, PanVerifyStatus.MISMATCH].contains(panStatus);

  bool get panDeletedDeactivated =>
      [PanVerifyStatus.DELETED_OR_DEACTIVATED].contains(panStatus);

  bool get panFake => [PanVerifyStatus.Fake].contains(panStatus);

  bool get panInvalid => [
        PanVerifyStatus.invalid,
        PanVerifyStatus.INVALID,
        PanVerifyStatus.MARKED_AS_DEATH,
        PanVerifyStatus.DISSOLUTION,
        PanVerifyStatus.UNDER_LIQUIDATION,
        PanVerifyStatus.LIQUIDATED,
      ].contains(panStatus);
}

enum PanVerifyStatus {
  successful,
  mismatch,
  invalid,
  SUCCESSFUL,
  MISMATCH,
  INVALID,
  DELETED_OR_DEACTIVATED,
  Fake,
  MARKED_AS_DEATH,
  DISSOLUTION,
  UNDER_LIQUIDATION,
  LIQUIDATED,
}
