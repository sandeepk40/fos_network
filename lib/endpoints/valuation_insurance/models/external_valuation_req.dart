import "package:json_annotation/json_annotation.dart";
part "external_valuation_req.g.dart";

@JsonSerializable()
class ExternalValuationRequest {
  @JsonKey(name: "leadId")
  final String leadId;
  @JsonKey(name: "vendorName")
  final String vendorName;

  ExternalValuationRequest({
    required this.leadId,
    required this.vendorName,
  });

  Map<String, dynamic> toJson() => _$ExternalValuationRequestToJson(this);
}
