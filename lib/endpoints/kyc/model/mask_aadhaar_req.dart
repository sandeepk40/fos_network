import "package:json_annotation/json_annotation.dart";

part "mask_aadhaar_req.g.dart";

@JsonSerializable()
class MaskAadhaarReq {
  @JsonKey(name: "type")
  late String type;

  @JsonKey(name: "data")
  late String data;

  MaskAadhaarReq({required this.type, required this.data});

  factory MaskAadhaarReq.fromJson(Map<String, dynamic> json) =>
      _$MaskAadhaarReqFromJson(json);

  Map<String, dynamic> toJson() => _$MaskAadhaarReqToJson(this);
}
