import "package:json_annotation/json_annotation.dart";

part 'parent_contract_detail_resp.g.dart';

@JsonSerializable()
class ParentContractDetailResp {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "data")
  final ParentContractResultData? data;

  ParentContractDetailResp({
    this.status,
    this.data,
  });

  factory ParentContractDetailResp.fromJson(Map<String, dynamic> json) {
    return _$ParentContractDetailRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ParentContractDetailRespToJson(this);
  }
}

@JsonSerializable()
class ParentContractResultData {
  @JsonKey(name: "customerId")
  final String customerId;
  @JsonKey(name: "customerName")
  final String customerName;
  @JsonKey(name: "contractNumber")
  final String contractNumber;
  @JsonKey(name: "soh")
  final String soh;
  @JsonKey(name: "numberOfInstalmentPending")
  final String numberOfInstalmentPending;

  ParentContractResultData({
    required this.customerId,
    required this.contractNumber,
    required this.customerName,
    required this.soh,
    required this.numberOfInstalmentPending
  });

  factory ParentContractResultData.fromJson(Map<String, dynamic> json) {
    return _$ParentContractResultDataFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ParentContractResultDataToJson(this);
  }
}

@JsonSerializable()
class ContractDetails {
  @JsonKey(name: "customerId", defaultValue: "")
  final String customerId;
  @JsonKey(name: "customerName", defaultValue: "")
  final String customerName;
  @JsonKey(name: "contractNumber", defaultValue: "")
  final String contractNumber;
  @JsonKey(name: "soh")
  final String soh;
  @JsonKey(name: "numberOfInstalmentPending")
  final double? numberOfInstalmentPending;

  ContractDetails(
      {required this.customerId,
        required this.customerName,
        required this.contractNumber,
        required this.soh,
        required this.numberOfInstalmentPending});

  factory ContractDetails.fromJson(Map<String, dynamic> json) {
    return _$ContractDetailsFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ContractDetailsToJson(this);
  }
}
