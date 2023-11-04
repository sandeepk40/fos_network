import "package:json_annotation/json_annotation.dart";

part "ocr_req.g.dart";

@JsonSerializable()
class OCRReq {
  @JsonKey(name: "type")
  final String kycType;

  @JsonKey(name: "data")
  final String image;

  OCRReq({
    required this.kycType,
    required this.image,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OCRReq &&
          runtimeType == other.runtimeType &&
          kycType == other.kycType &&
          image == other.image;

  @override
  int get hashCode => kycType.hashCode ^ image.hashCode;

  factory OCRReq.fromJson(Map<String, dynamic> json) => _$OCRReqFromJson(json);

  Map<String, dynamic> toJson() => _$OCRReqToJson(this);
}
