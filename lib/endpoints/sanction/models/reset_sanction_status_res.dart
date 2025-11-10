import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "reset_sanction_status_res.g.dart";

@JsonSerializable()
class ResetSanctionStatusRes {
  ResetSanctionStatusRes({
    required this.status,
    this.errorResponse,
    this.warningMessages,
  });

  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  @JsonKey(name: "warningMessages")
  final WarningMessages? warningMessages;

  factory ResetSanctionStatusRes.fromJson(Map<String, dynamic> json) =>
      _$ResetSanctionStatusResFromJson(json);

  Map<String, dynamic> toJson() => _$ResetSanctionStatusResToJson(this);
}

@JsonSerializable()
class WarningMessages {
  WarningMessages({
    required this.code,
    required this.messages,
  });

  @JsonKey(name: "code")
  final String code;

  @JsonKey(name: "messages")
  final List<String> messages;

  factory WarningMessages.fromJson(Map<String, dynamic> json) =>
      _$WarningMessagesFromJson(json);

  Map<String, dynamic> toJson() => _$WarningMessagesToJson(this);
}
