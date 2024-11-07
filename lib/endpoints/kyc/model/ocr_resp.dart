import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../leads/models/customer_detail_resp.dart";
import "../../reports/models/cpv/cpv_details.dart";
import "kyc_loan_application_req.dart";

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

  @JsonKey(name: "pincode")
  late String pincode;

  @JsonKey(name: "address")
  late OcrAddressModel? address;

  OCRData(
      {required this.documentNumber,
      this.expiry = "",
      this.dob = "",
      this.fileNumber = "",
      this.nameOnCard = "",
      this.documentType = "",
      this.fatherName = "",
        this.pincode="",this.address});

  factory OCRData.fromJson(Map<String, dynamic> json) =>
      _$OCRDataFromJson(json);

  Map<String, dynamic> toJson() => _$OCRDataToJson(this);
}

@JsonSerializable()
class OcrAddressModel {
  OcrAddressModel({
    required this.addressType,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressLine3,
  });

  final String? addressType;
  static const String addressTypeKey = "addressType";

  final String? addressLine1;
  static const String addressLine1Key = "addressLine1";

  final String? addressLine2;
  static const String addressLine2Key = "addressLine2";

  final String? addressLine3;
  static const String addressLine3Key = "addressLine3";


  factory OcrAddressModel.fromJson(Map<String, dynamic> json) => _$OcrAddressModelFromJson(json);

  Map<String, dynamic> toJson() => _$OcrAddressModelToJson(this);

}

