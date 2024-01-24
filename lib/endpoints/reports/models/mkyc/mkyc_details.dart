import "package:json_annotation/json_annotation.dart";

part "mkyc_details.g.dart";

@JsonSerializable()
class MKYCDetails {
  @JsonKey(name: "doc_type")
  final String? docType;

  @JsonKey(name: "id_number")
  final String? idNumber;

  @JsonKey(name: "dl_status")
  final String? dlStatus;

  @JsonKey(name: "dob")
  final String? dob;

  @JsonKey(name: "date_of_issue")
  final String? dateOfIssue;

  @JsonKey(name: "name")
  final String? name;

  @JsonKey(name: "gender")
  final String? gender;

  @JsonKey(name: "address")
  final String? address;

  @JsonKey(name: "relatives_name")
  final String? relativesName;

  @JsonKey(name: "t_validity_to")
  final String? tValidityTo;

  @JsonKey(name: "nt_validity_to")
  final String? nTValidityTo;

  @JsonKey(name: "cov")
  final List<String>? cov;

  @JsonKey(name: "name_on_card")
  final String? nameOnCard;

  @JsonKey(name: "date_of_birth")
  final String? dateOfBirth;

  @JsonKey(name: "house_no")
  final String? houseNo;

  @JsonKey(name: "district")
  final String? district;

  @JsonKey(name: "state")
  final String? state;

  @JsonKey(name: "rln_name")
  final String? rlnName;

  MKYCDetails({
    required this.docType,
    this.dateOfBirth,
    this.dlStatus,
    this.dob,
    required this.idNumber,
    this.rlnName,
    this.name,
    required this.gender,
    this.address,
    this.state,
    this.district,
    this.houseNo,
    this.nameOnCard,
    this.nTValidityTo,
    this.tValidityTo,
    this.dateOfIssue,
    this.relativesName,
    this.cov,
  });

  factory MKYCDetails.fromJson(Map<String, dynamic> json) =>
      _$MKYCDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$MKYCDetailsToJson(this);
}

enum VoterIdDetails {
  voterIdNo("Voter ID No"),
  nameOnCard("Name on Card"),
  dob("DOB"),
  gender("Gender"),
  houseNo("House No"),
  district("District"),
  state("State"),
  relationName("Relation Name");

  const VoterIdDetails(this.value);

  final String value;
}

enum DrivingLicenceDetails {
  dlIdNo("DL ID No"),
  name("Name"),
  relativesName("Relatives Name"),
  dob("DOB"),
  gender("Gender"),
  dateOfIssue("Date of Issue"),
  dlStatus("DL status"),
  address("Address"),
  cov("cov"),
  tValidityTill("T Validity till"),
  ntValidityTill("NT Validity till");

  const DrivingLicenceDetails(this.value);

  final String value;
}
