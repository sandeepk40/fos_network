import 'package:json_annotation/json_annotation.dart';

part 'eligibility_resp.g.dart';

@JsonSerializable()
class EligibilityResponse {
  @JsonKey(name: 'status')
  final String status;

  @JsonKey(name: 'data')
  final EligibilityData data;

  EligibilityResponse({
    required this.status,
    required this.data,
  });

  factory EligibilityResponse.fromJson(Map<String, dynamic> json) =>
      _$EligibilityResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EligibilityResponseToJson(this);
}

@JsonSerializable()
class EligibilityData {
  @JsonKey(name: 'apiName')
  final String apiName;

  @JsonKey(name: 'data')
  final String data;

  EligibilityData({
    required this.apiName,
    required this.data,
  });

  factory EligibilityData.fromJson(Map<String, dynamic> json) =>
      _$EligibilityDataFromJson(json);

  Map<String, dynamic> toJson() => _$EligibilityDataToJson(this);
}
