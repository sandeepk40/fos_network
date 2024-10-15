import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "ocr_resp.g.dart";

@JsonSerializable()
class OCRResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late OCRData? data;

  OCRResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory OCRResp.fromJson(Map<String, dynamic> json) =>
      _$OCRRespFromJson(json);

  Map<String, dynamic> toJson() => _$OCRRespToJson(this);
}

@JsonSerializable()
class OCRData {
  @JsonKey(name: "documentNumber")
  final String documentNumber;

  @JsonKey(name: "expiry")
  late String expiry;

  @JsonKey(name: "dob")
  late String dob;

  @JsonKey(name: "fileNumber")
  late String fileNumber;

  @JsonKey(name: "nameOnCard")
  late String nameOnCard;

  @JsonKey(name: "documentType")
  late String documentType;

  @JsonKey(name: "fatherName")
  late String fatherName;

  @JsonKey(name: "address")
  late String address;

  OCRData(
      {required this.documentNumber,
      this.expiry = "",
      this.dob = "",
      this.fileNumber = "",
      this.nameOnCard = "",
      this.documentType = "",
      this.fatherName = "", this.address=""});

  factory OCRData.fromJson(Map<String, dynamic> json) =>
      _$OCRDataFromJson(json);

  Map<String, dynamic> toJson() => _$OCRDataToJson(this);
}
