import "package:json_annotation/json_annotation.dart";

part "vahan_verify_req.g.dart";

@JsonSerializable()
class VahanVerifyReq {
  @JsonKey(name: "data")
  late VahanRCNOReq data;

  VahanVerifyReq({
    required this.data,
  });
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is VahanVerifyReq &&
              runtimeType == other.runtimeType &&
              data == other.data;
  @override
  int get hashCode => data.hashCode ;

  factory VahanVerifyReq.fromJson(Map<String, dynamic> json) =>
      _$VahanVerifyReqFromJson(json);

  Map<String, dynamic> toJson() => _$VahanVerifyReqToJson(this);
}

@JsonSerializable()
class VahanRCNOReq {
  @JsonKey(name: "rc_number")
  late String rcNumber;

  VahanRCNOReq(
      {required this.rcNumber,});

  factory VahanRCNOReq.fromJson(Map<String, dynamic> json) =>
      _$VahanRCNOReqFromJson(json);

  Map<String, dynamic> toJson() => _$VahanRCNOReqToJson(this);
}
