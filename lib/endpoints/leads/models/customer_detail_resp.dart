import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "customer_detail_resp.g.dart";

@JsonSerializable()
class CustomerDetailsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late CustomerDetail data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CustomerDetailsResp(
      {required this.status,
      required this.data,
      this.errorCode = "",
      this.errorResponse});

  factory CustomerDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$CustomerDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerDetailsRespToJson(this);
}

@JsonSerializable()
class CustomerDetail {
  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "isPoliticallyExposed")
  final String? isPoliticallyExposed;

  @JsonKey(name: "salutation")
  final String? salutation;

  @JsonKey(name: "firstName")
  final String? firstName;

  @JsonKey(name: "middleName")
  final String? middleName;

  @JsonKey(name: "fatherName")
  final String? fatherName;

  @JsonKey(name: "spouseName")
  final String? spouseName;

  @JsonKey(name: "lastName")
  final String? lastName;

  @JsonKey(name: "dob")
  final String? dob;

  @JsonKey(name: "gender")
  final String? gender;

  @JsonKey(name: "nationality")
  final String? nationality;

  @JsonKey(name: "alternateMobileNumber")
  final String? alternateMobileNumber;

  @JsonKey(name: "emailId")
  final String? emailId;

  @JsonKey(name: "mobileNumber")
  final String? mobileNumber;

  @JsonKey(name: "entityCode")
  final String? entityCode;

  @JsonKey(name: "addresses")
  late List<Addresses> addresses;

  @JsonKey(name: "customerType")
  String? customerType;

  @JsonKey(name: "applicantId")
  String? applicantId;

  CustomerDetail(
      {required this.customerId,
      this.addresses = const [],
      required this.isPoliticallyExposed,
      required this.salutation,
      required this.firstName,
      required this.middleName,
      this.fatherName,
      this.spouseName,
      required this.lastName,
      required this.dob,
      required this.gender,
      required this.nationality,
      required this.alternateMobileNumber,
      this.emailId,
      required this.mobileNumber,
      required this.entityCode,
      this.customerType = "",
      required this.applicantId});

  factory CustomerDetail.fromJson(Map<String, dynamic> json) =>
      _$CustomerDetailFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerDetailToJson(this);
}

@JsonSerializable()
class Addresses {
  @JsonKey(name: "addressId")
  final String addressId;

  @JsonKey(name: "addressType")
  final String addressType;

  @JsonKey(name: "addressLine1")
  final String addressLine1;

  @JsonKey(name: "addressLine2")
  final String addressLine2;

  @JsonKey(name: "addressLine3")
  final String? addressLine3;

  @JsonKey(name: "pincode")
  final String pincode;

  @JsonKey(name: "city")
  final String city;

  @JsonKey(name: "taluka")
  final String taluka;

  @JsonKey(name: "district")
  final String district;

  @JsonKey(name: "state")
  final String state;

  @JsonKey(name: "residenceOwnership")
  final String? residenceOwnership;

  @JsonKey(name: "addressProofType")
  final String? addressProofType;

  @JsonKey(name: "addressProofNumber")
  final String? addressProofNumber;

  @JsonKey(name: "addressProofReferenceId")
  final String? addressProofReferenceId;

  @JsonKey(name: "noOfYearsInCurrentResidence")
  final int? noOfYearsInCurrentResidence;

  @JsonKey(name: "geoLocation")
  final String? geoLocation;

  @JsonKey(name: "cpvStatus")
  final String? cpvStatus;

  @JsonKey(name: "isAddressSameAsPrimary")
  final bool? isAddressSameAsPrimary;

  @JsonKey(name: "isReassignEnabled")
  final bool? isReassignEnabled;

  @JsonKey(name: "noOfMonthsInCurrentResidence")
  final int? noOfMonthsInCurrentResidence;

  @JsonKey(name: "addressSameAsApplicant")
  final bool? addressSameAsApplicant;

  @JsonKey(name: "cityCode")
  final String? cityCode;

  @JsonKey(name: "talukCode")
  final String? talukCode;

  @JsonKey(name: "districtCode")
  final String? districtCode;

  @JsonKey(name: "stateCode")
  final String? stateCode;

  Addresses(
      this.addressId,
      this.noOfMonthsInCurrentResidence,
      this.addressSameAsApplicant,
      this.cityCode,
      this.talukCode,
      this.districtCode,
      this.stateCode, 
      {required this.addressType,
      required this.addressLine1,
      required this.addressLine2,
      required this.pincode,
      this.addressLine3,
      required this.city,
      required this.taluka,
      required this.district,
      required this.state,
      this.isAddressSameAsPrimary,
      this.residenceOwnership,
      this.addressProofType,
      this.addressProofNumber,
      this.cpvStatus,
      this.addressProofReferenceId,
      this.noOfYearsInCurrentResidence,
      this.geoLocation,
      this.isReassignEnabled});

  factory Addresses.fromJson(Map<String, dynamic> json) =>
      _$AddressesFromJson(json);

  Map<String, dynamic> toJson() => _$AddressesToJson(this);
}
