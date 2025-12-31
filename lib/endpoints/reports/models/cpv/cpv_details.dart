import "package:json_annotation/json_annotation.dart";

part "cpv_details.g.dart";

@JsonSerializable()
class CPVData {
  @JsonKey(name: "cpvDetails")
  final CPVDetails cpvDetails;
  @JsonKey(name: "addressDetails")
  final AddressDetails addressDetails;

  CPVData(this.cpvDetails, this.addressDetails);

  factory CPVData.fromJson(Map<String, dynamic> json) =>
      _$CPVDataFromJson(json);

  Map<String, dynamic> toJson() => _$CPVDataToJson(this);
}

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
  final bool? residentStability;

  @JsonKey(name: "residenceStabilityDuration")
  final String? residenceStabilityDuration;

  @JsonKey(name: "fiDoneBy")
  final String? fiDoneBy;

  @JsonKey(name: "dateOfFISubmission")
  final String? dateOfFISubmission;

  @JsonKey(name: "addressProofType")
  final String? addressProofType;

  @JsonKey(name: "working")
  final bool? working;

  @JsonKey(name: "subsidyReceipt")
  final bool? subsidyReceipt;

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

  @JsonKey(name: "residenceLocationAccessibility")
  final String? residenceLocationAccessibility;

  @JsonKey(name: "residenceConstruction")
  final String? residenceConstruction;

  @JsonKey(name: "premisesAllowed")
  final bool? premisesAllowed;

  @JsonKey(name: "workLocationAccessibility")
  final String? workLocationAccessibility;

  @JsonKey(name: "geoCode")
  final String? geoCode;

  @JsonKey(name: "addressGeocode")
  final String? addressGeocode;

  @JsonKey(name: "distance")
  final String? distance;

  CPVDetails(
      {this.cpvId,
      this.name,
      this.mobileNo,
      this.addressType,
      this.permanentAddress,
      this.workAddress,
      this.currentAddress,
      required this.cpvReference,
      required this.cpvDocs,
      this.residenceOwnership,
      this.residencyType,
      this.residentStability,
      this.residenceStabilityDuration,
      this.working,
      this.subsidyReceipt,
      this.pincode,
      this.city,
      this.taluka,
      this.district,
      this.state,
      this.cpvOutcome,
      this.fiRemarks,
      this.personMet,
      this.relation,
      this.residenceLocationAccessibility,
      this.residenceConstruction,
      this.premisesAllowed,
      this.workLocationAccessibility,
      this.geoCode,
      this.addressGeocode,
      this.distance,
      this.fiDoneBy,
      this.dateOfFISubmission,
      this.addressProofType});

  factory CPVDetails.fromJson(Map<String, dynamic> json) =>
      _$CPVDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$CPVDetailsToJson(this);
}

@JsonSerializable()
class AddressDetails {
  @JsonKey(name: "geoLocation")
  final String? geoCode;

  AddressDetails(this.geoCode);

  factory AddressDetails.fromJson(Map<String, dynamic> json) =>
      _$AddressDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AddressDetailsToJson(this);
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
    this.referenceDetails,
    this.referenceName,
    this.referenceMobileNumber,
    this.relationship,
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

  @JsonKey(name: "gcpId")
  final String? gcpId;

  @JsonKey(name: "dmsId")
  final String? dmsId;

  CPVDocs({
    this.documentName,
    this.documentTitle,
    this.docId,
    this.gcpId,
    this.dmsId,
  });

  factory CPVDocs.fromJson(Map<String, dynamic> json) =>
      _$CPVDocsFromJson(json);

  Map<String, dynamic> toJson() => _$CPVDocsToJson(this);
}
