import "dart:convert";

import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "address_verification_resp.g.dart";

AddressVerificationResp addressVerificationRespFromJson(String str) =>
    AddressVerificationResp.fromJson(json.decode(str));

String addressVerificationRespToJson(AddressVerificationResp data) =>
    json.encode(data.toJson());

@JsonSerializable()
class AddressVerificationResp {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  Data? data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AddressVerificationResp({
    this.status,
    this.data,
    this.errorCode,
    this.errorResponse,
  });

  factory AddressVerificationResp.fromJson(Map<String, dynamic> json) =>
      _$AddressVerificationRespFromJson(json);

  Map<String, dynamic> toJson() => _$AddressVerificationRespToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "entityType")
  String? entityType;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "mobileNumber")
  String? mobileNumber;
  @JsonKey(name: "verificationAddress")
  VerificationAddress? verificationAddress;
  @JsonKey(name: "createdBy")
  String? createdBy;
  @JsonKey(name: "assignedTo")
  String? assignedTo;
  @JsonKey(name: "cpvId")
  String? cpvId;
  @JsonKey(name: "cpvTaskStatus")
  String? cpvTaskStatus;
  @JsonKey(name: "isMandatory")
  bool? isMandatory;
  // Newly added fields
  @JsonKey(name: "isAssigned")
  bool? isAssigned;
  @JsonKey(name: "isReassigned")
  bool? isReassigned;
  @JsonKey(name: "assignerName")
  String? assignerName;
  @JsonKey(name: "assignerRemarks")
  String? assignerRemarks;
  @JsonKey(name: "assignerContact")
  String? assignerContact;
  @JsonKey(name: "assigneeName")
  String? assigneeName;
  @JsonKey(name: "assigneeContact")
  String? assigneeContact;
  @JsonKey(name: "originOfRequest")
  String? originOfRequest;

  Data({
    this.entityType,
    this.name,
    this.mobileNumber,
    this.verificationAddress,
    this.createdBy,
    this.assignedTo,
    this.cpvId,
    this.cpvTaskStatus,
    this.isMandatory,
    this.isAssigned,
    this.isReassigned,
    this.assignerName,
    this.assignerRemarks,
    this.assignerContact,
    this.assigneeName,
    this.assigneeContact,
    this.originOfRequest,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Data &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          entityType == other.entityType &&
          mobileNumber == other.mobileNumber &&
          createdBy == other.createdBy &&
          assignedTo == other.assignedTo &&
          cpvId == other.cpvId &&
          cpvTaskStatus == other.cpvTaskStatus &&
          isMandatory == other.isMandatory &&
          isAssigned == other.isAssigned &&
          isReassigned == other.isReassigned &&
          assignerName == other.assignerName &&
          assignerRemarks == other.assignerRemarks &&
          assignerContact == other.assignerContact &&
          assigneeName == other.assigneeName &&
          assigneeContact == other.assigneeContact &&
          originOfRequest == other.originOfRequest;

  @override
  int get hashCode =>
      name.hashCode ^
      entityType.hashCode ^
      mobileNumber.hashCode ^
      createdBy.hashCode ^
      assignedTo.hashCode ^
      cpvId.hashCode ^
      cpvTaskStatus.hashCode ^
      isMandatory.hashCode ^
      isAssigned.hashCode ^
      isReassigned.hashCode ^
      assignerName.hashCode ^
      assignerRemarks.hashCode ^
      assignerContact.hashCode ^
      assigneeName.hashCode ^
      assigneeContact.hashCode ^
      originOfRequest.hashCode;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class VerificationAddress {
  @JsonKey(name: "addressType")
  String? addressType;
  @JsonKey(name: "addressLine1")
  String? addressLine1;
  @JsonKey(name: "addressLine2")
  String? addressLine2;
  @JsonKey(name: "addressLine3")
  String? addressLine3;
  @JsonKey(name: "pincode")
  String? pincode;
  @JsonKey(name: "city")
  String? city;
  @JsonKey(name: "taluk")
  String? taluk;
  @JsonKey(name: "district")
  String? district;
  @JsonKey(name: "state")
  String? state;

  VerificationAddress({
    this.addressType,
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.pincode,
    this.city,
    this.taluk,
    this.district,
    this.state,
  });

  factory VerificationAddress.fromJson(Map<String, dynamic> json) =>
      _$VerificationAddressFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationAddressToJson(this);
}
