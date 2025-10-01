import "package:json_annotation/json_annotation.dart";

part 'pcl_req.g.dart';

@JsonSerializable()
class PCLRequest {
  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "contractNo")
  final String contractNo;

  @JsonKey(name: "empCode")
  final String? empCode;

  PCLRequest({required this.leadId, required this.contractNo, this.empCode});

  factory PCLRequest.fromJson(Map<String, dynamic> json) =>
      _$PCLRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PCLRequestToJson(this);
}
