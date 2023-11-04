import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "kyc_details_resp.g.dart";

@JsonSerializable()
class KYCDetailsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  KYCReportData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  KYCDetailsResp({required this.status, this.data, this.errorResponse});

  factory KYCDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$KYCDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$KYCDetailsRespToJson(this);
}

@JsonSerializable()
class KYCReportData {
  @JsonKey(name: "firstName")
  final String firstName;

  @JsonKey(name: "middleName")
  final String middleName;

  @JsonKey(name: "lastName")
  final String lastName;

  @JsonKey(name: "dob")
  final String dob;

  @JsonKey(name: "gender")
  final String gender;

  @JsonKey(name: "address")
  final String address;

  @JsonKey(name: "pinCode")
  final String pincode;

  @JsonKey(name: "poiTitle")
  final String poiTitle;

  @JsonKey(name: "poiNumber")
  final String poiNumber;

  @JsonKey(name: "ids")
  List<KYCReportID> ids;

  @JsonKey(name: "photo")
  String? photo;

  KYCReportData(
      {required this.firstName,
      required this.middleName,
      required this.lastName,
      required this.dob,
      required this.gender,
      required this.address,
      required this.pincode,
      required this.poiTitle,
      required this.poiNumber,
      required this.ids,
      this.photo});

  factory KYCReportData.fromJson(Map<String, dynamic> json) =>
      _$KYCReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$KYCReportDataToJson(this);
}

@JsonSerializable()
class KYCReportID {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "value")
  final String value;

  KYCReportID({required this.title, required this.value});

  factory KYCReportID.fromJson(Map<String, dynamic> json) =>
      _$KYCReportIDFromJson(json);

  Map<String, dynamic> toJson() => _$KYCReportIDToJson(this);
}
