import "package:json_annotation/json_annotation.dart";

part "cpv_details.g.dart";

@JsonSerializable()
class CPVDetails {
  @JsonKey(name: "cpvId")
  final String? cpvId;

  @JsonKey(name: "name")
  final String? name;

  @JsonKey(name: "mobileNo")
  final String? mobileNo;

  @JsonKey(name: "addressType")
  final String? addressType;

  @JsonKey(name: "permanentAddress")
  final String? permanentAddress;

  @JsonKey(name: "workAddress")
  final String? workAddress;

  @JsonKey(name: "currentAddress")
  final String? currentAddress;

  @JsonKey(name: "cpvReference")
  final List<CPVReference> cpvReference;

  @JsonKey(name: "cpvDocs")
  final List<CPVDocs> cpvDocs;

  @JsonKey(name: "residenceOwnership")
  final String? residenceOwnership;

  @JsonKey(name: "residencyType")
  final String? residencyType;

  @JsonKey(name: "residentStability")
  final String? residentStability;

  @JsonKey(name: "working")
  final String? working;

  @JsonKey(name: "subsidyReceipt")
  final String? subsidyReceipt;

  @JsonKey(name: "pincode")
  final String? pincode;

  @JsonKey(name: "city")
  final String? city;

  @JsonKey(name: "taluka")
  final String? taluka;

  @JsonKey(name: "district")
  final String? district;

  @JsonKey(name: "state")
  final String? state;

  @JsonKey(name: "cpvOutcome")
  final String? cpvOutcome;

  @JsonKey(name: "fiRemarks")
  final String? fiRemarks;

  @JsonKey(name: "personMet")
  final String? personMet;

  @JsonKey(name: "relation")
  final String? relation;

  CPVDetails({
    required this.cpvId,
    required this.name,
    required this.mobileNo,
    required this.addressType,
    required this.permanentAddress,
    required this.workAddress,
    required this.currentAddress,
    required this.cpvReference,
    required this.cpvDocs,
    required this.residenceOwnership,
    required this.residencyType,
    required this.residentStability,
    required this.working,
    required this.subsidyReceipt,
    required this.pincode,
    required this.city,
    required this.taluka,
    required this.district,
    required this.state,
    required this.cpvOutcome,
    required this.fiRemarks,
    required this.personMet,
    required this.relation,
  });

  factory CPVDetails.fromJson(Map<String, dynamic> json) =>
      _$CPVDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$CPVDetailsToJson(this);
}

@JsonSerializable()
class CPVReference {
  @JsonKey(name: "referenceDetails")
  final String? referenceDetails;

  @JsonKey(name: "referenceName")
  final String? referenceName;

  @JsonKey(name: "referenceMobileNumber")
  final String? referenceMobileNumber;

  @JsonKey(name: "relationship")
  final String? relationship;

  CPVReference({
    required this.referenceDetails,
    required this.referenceName,
    required this.referenceMobileNumber,
    required this.relationship,
  });

  factory CPVReference.fromJson(Map<String, dynamic> json) =>
      _$CPVReferenceFromJson(json);

  Map<String, dynamic> toJson() => _$CPVReferenceToJson(this);
}

@JsonSerializable()
class CPVDocs {
  @JsonKey(name: "documentName")
  final String? documentName;

  @JsonKey(name: "documentTitle")
  final String? documentTitle;

  @JsonKey(name: "docId")
  final String? docId;

  CPVDocs({
    required this.documentName,
    required this.documentTitle,
    required this.docId,
  });

  factory CPVDocs.fromJson(Map<String, dynamic> json) =>
      _$CPVDocsFromJson(json);

  Map<String, dynamic> toJson() => _$CPVDocsToJson(this);
}
