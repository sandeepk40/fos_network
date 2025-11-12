import 'package:json_annotation/json_annotation.dart';

part 'reset_sanction_status_req.g.dart';

@JsonSerializable()
class ResetSanctionStatusReq {
  ResetSanctionStatusReq({
    required this.applicationId,
    required this.customerId,
    this.customerType, ///Option Parameter for NTM User
  });

  @JsonKey(name: "applicationId")
  final String applicationId;

  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "customerType",includeIfNull: false)
  final String? customerType;  ///Option Parameter for NTM User

  factory ResetSanctionStatusReq.fromJson(Map<String, dynamic> json) =>
      _$ResetSanctionStatusReqFromJson(json);

  Map<String, dynamic> toJson() => _$ResetSanctionStatusReqToJson(this);

}
