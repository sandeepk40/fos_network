import "package:json_annotation/json_annotation.dart";

part "cpv_req.g.dart";

@JsonSerializable()
class CpvReqModel {
  @JsonKey(name: "entityType")
  final String entityType;
  @JsonKey(name: "name")
  final String name;
  @JsonKey(name: "mobileNumber")
  final String mobileNumber;
  @JsonKey(name: "verificationAddress")
  final VerificationAddressReq verificationAddress;
  @JsonKey(name: "createdBy")
  final String createdBy;
  @JsonKey(name: "assignedTo")
  final String assignedTo;
  @JsonKey(name: "isMandatory")
  final bool isMandatory;
  @JsonKey(name: "originOfRequest")
  final String? originOfRequest;
  @JsonKey(name: "isAssigned")
  final bool? isAssigned;
  @JsonKey(name: "assignerName")
  final String? assignerName;
  @JsonKey(name: "assignerRemarks")
  final String? assignerRemarks;
  @JsonKey(name: "assignerContact")
  final String? assignerContact;
  @JsonKey(name: "assigneeName")
  final String? assigneeName;
  @JsonKey(name: "assigneeContact")
  final String? assigneeContact;
  @JsonKey(name: "isReassigned")
  final bool? isReassigned;

  CpvReqModel({
    required this.entityType,
    required this.name,
    this.originOfRequest,
    required this.mobileNumber,
    required this.verificationAddress,
    required this.createdBy,
    required this.assignedTo,
    required this.isMandatory,
    this.isAssigned,
    this.assignerName,
    this.assignerRemarks,
    this.assignerContact,
    this.assigneeName,
    this.assigneeContact,
    this.isReassigned,
  });

  factory CpvReqModel.fromJson(Map<String, dynamic> json) =>
      _$CpvReqModelFromJson(json);

  Map<String, dynamic> toJson() => _$CpvReqModelToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CpvReqModel &&
          runtimeType == other.runtimeType &&
          entityType == other.entityType &&
          name == other.name &&
          mobileNumber == other.mobileNumber &&
          verificationAddress == other.verificationAddress &&
          createdBy == other.createdBy &&
          assignedTo == other.assignedTo &&
          isMandatory == other.isMandatory &&
          isAssigned == other.isAssigned &&
          assignerName == other.assignerName &&
          assignerRemarks == other.assignerRemarks &&
          assignerContact == other.assignerContact &&
          assigneeName == other.assigneeName &&
          assigneeContact == other.assigneeContact;

  @override
  int get hashCode =>
      entityType.hashCode ^
      name.hashCode ^
      mobileNumber.hashCode ^
      verificationAddress.hashCode ^
      createdBy.hashCode ^
      assignedTo.hashCode ^
      isMandatory.hashCode ^
      isAssigned.hashCode ^
      assignerName.hashCode ^
      assignerRemarks.hashCode ^
      assignerContact.hashCode ^
      assigneeName.hashCode ^
      assigneeContact.hashCode;

  @override
  String toString() {
    return "entityType: $entityType, "
        "name: $name, "
        "mobileNumber: $mobileNumber, "
        "verificationAddress: $verificationAddress, "
        "createdBy: $createdBy, "
        "assignedTo: $assignedTo, "
        "isMandatory: $isMandatory, "
        "originOfRequest: $originOfRequest, "
        "isAssigned: $isAssigned,"
        " assignerName: $assignerName, "
        "assignerRemarks: $assignerRemarks, "
        "assignerContact: $assignerContact,"
        " assigneeName: $assigneeName, "
        "assigneeContact: $assigneeContact";
  }
}

@JsonSerializable()
class VerificationAddressReq {
  @JsonKey(name: "addressType")
  final String addressType;
  @JsonKey(name: "addressLine1")
  final String addressLine1;
  @JsonKey(name: "addressLine2")
  final String addressLine2;
  @JsonKey(name: "addressLine3")
  final String addressLine3;
  @JsonKey(name: "pincode")
  final String pincode;
  @JsonKey(name: "city")
  final String city;
  @JsonKey(name: "taluk")
  final String taluk;
  @JsonKey(name: "district")
  final String district;
  @JsonKey(name: "state")
  final String state;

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

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VerificationAddressReq &&
          runtimeType == other.runtimeType &&
          addressType == other.addressType &&
          addressLine1 == other.addressLine1 &&
          addressLine2 == other.addressLine2 &&
          addressLine3 == other.addressLine3 &&
          pincode == other.pincode &&
          city == other.city &&
          taluk == other.taluk &&
          district == other.district &&
          state == other.state;

  @override
  int get hashCode =>
      addressType.hashCode ^
      addressLine1.hashCode ^
      addressLine2.hashCode ^
      addressLine3.hashCode ^
      pincode.hashCode ^
      city.hashCode ^
      taluk.hashCode ^
      district.hashCode ^
      state.hashCode;

  @override
  String toString() {
    return "addressType: $addressType, "
        "addressLine1: $addressLine1, "
        "addressLine2: $addressLine2, "
        "addressLine3: $addressLine3, "
        "pincode: $pincode, "
        "city: $city, "
        "taluk: $taluk, "
        "district: $district, "
        "state: $state";
  }
}
