import "package:json_annotation/json_annotation.dart";

part 'parent_contract_detail_req.g.dart';

@JsonSerializable()
class ParentContractDetailReq {
  @JsonKey(name: "contractNumber")
  late String? contractNumber;

  ParentContractDetailReq({required this.contractNumber});

  factory ParentContractDetailReq.fromJson(Map<String, dynamic> json) =>
      _$ParentContractDetailReqFromJson(json);

  Map<String, dynamic> toJson() => _$ParentContractDetailReqToJson(this);
}


