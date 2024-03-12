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

  @JsonKey(name: "surname")
  final String? surname;

  @JsonKey(name: "application_date")
  final String? applicationDate;

  @JsonKey(name: "passport_status")
  final String? passportStatus;

  @JsonKey(name: "file_number")
  final String? fileNumber;

  MKYCDetails(
      {required this.docType,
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
      this.fileNumber,
      this.passportStatus,
      this.applicationDate,
      this.surname});

  factory MKYCDetails.fromJson(Map<String, dynamic> json) =>
      _$MKYCDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$MKYCDetailsToJson(this);
}
