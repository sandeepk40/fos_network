import 'package:json_annotation/json_annotation.dart';
import "package:network/endpoints/common/error_response.dart";
part 'kebab_enable_disable_resp.g.dart';

@JsonSerializable()
class ApiResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late KebabEnableDisableResp data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ApiResponse({required this.status, required this.data,this.errorResponse});

  factory ApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);
}

@JsonSerializable()
class KebabEnableDisableResp {
  @JsonKey(name: "verticalCode")
  late String verticalCode;

  @JsonKey(name: "contractType")
  late String contractType;

  @JsonKey(name: "stage")
  late String stage;

  @JsonKey(name: "kebabMenuDisplay")
  final List<KebabMenuDisplay>? kebabMenuDisplay;

  KebabEnableDisableResp({
    required this.verticalCode,
    required this.contractType,
    required this.stage,
    this.kebabMenuDisplay,
  });

  factory KebabEnableDisableResp.fromJson(Map<String, dynamic> json) =>
      _$KebabEnableDisableRespFromJson(json);

  Map<String, dynamic> toJson() => _$KebabEnableDisableRespToJson(this);
}

@JsonSerializable()
class KebabMenuDisplay {
  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "enabled")
  late String enabled;

  @JsonKey(name: "isVisible")
  late String isVisible;

  KebabMenuDisplay(
      {required this.name, required this.enabled, required this.isVisible});

  factory KebabMenuDisplay.fromJson(Map<String, dynamic> json) =>
      _$KebabMenuDisplayFromJson(json);

  Map<String, dynamic> toJson() => _$KebabMenuDisplayToJson(this);
}
