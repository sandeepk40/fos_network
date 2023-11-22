// To parse this JSON data, do
//
//     final cpvReqModel = cpvReqModelFromJson(jsonString);

import "package:json_annotation/json_annotation.dart";

part "cpv_req_model.g.dart";

@JsonSerializable()
class CpvReqModel {
  @JsonKey(name: "entityType")
  String entityType;
  @JsonKey(name: "name")
  String name;
  @JsonKey(name: "mobileNumber")
  String mobileNumber;
  @JsonKey(name: "verificationAddress")
  VerificationAddressReq verificationAddress;
  @JsonKey(name: "createdBy")
  String createdBy;
  @JsonKey(name: "assignedTo")
  String assignedTo;
  @JsonKey(name: "isMandatory")
  bool isMandatory;

  CpvReqModel({
    required this.entityType,
    required this.name,
    required this.mobileNumber,
    required this.verificationAddress,
    required this.createdBy,
    required this.assignedTo,
    required this.isMandatory,
  });

  factory CpvReqModel.fromJson(Map<String, dynamic> json) =>
      _$CpvReqModelFromJson(json);

  Map<String, dynamic> toJson() => _$CpvReqModelToJson(this);
}

@JsonSerializable()
class VerificationAddressReq {
  @JsonKey(name: "addressType")
  String addressType;
  @JsonKey(name: "addressLine1")
  String addressLine1;
  @JsonKey(name: "addressLine2")
  String addressLine2;
  @JsonKey(name: "addressLine3")
  String addressLine3;
  @JsonKey(name: "pincode")
  String pincode;
  @JsonKey(name: "city")
  String city;
  @JsonKey(name: "taluk")
  String taluk;
  @JsonKey(name: "district")
  String district;
  @JsonKey(name: "state")
  String state;

  VerificationAddressReq({
    required this.addressType,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressLine3,
    required this.pincode,
    required this.city,
    required this.taluk,
    required this.district,
    required this.state,
  });

  factory VerificationAddressReq.fromJson(Map<String, dynamic> json) =>
      _$VerificationAddressReqFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationAddressReqToJson(this);
}
