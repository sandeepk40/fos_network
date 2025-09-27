import "package:json_annotation/json_annotation.dart";
import "../../../common/error_response.dart";
part "verify_vahan_res.g.dart";

@JsonSerializable()
class VerifyVahanResp {
  VerifyVahanResp({required this.status, this.data, this.errorResponse});

  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final VerifyVahanData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory VerifyVahanResp.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanRespFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanRespToJson(this);
}

@JsonSerializable()
class VerifyVahanData {
  @JsonKey(name: "result")
  final VerifyVahanResultsData? result;

  VerifyVahanData({this.result});

  factory VerifyVahanData.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanDataFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanDataToJson(this);
}

@JsonSerializable()
class VerifyVahanResultsData {
  @JsonKey(name: "rc_engine_number", defaultValue: "")
  final String? rcEngineNumber;

  @JsonKey(name: "rc_chassis_number", defaultValue: "")
  final String? rcChassisNumber;

  @JsonKey(name: "user_name", defaultValue: "")
  final String? ownerName;

  @JsonKey(name: "insurance")
  final VerifyVahanInsuranceData? insurance;

  @JsonKey(name: "state", defaultValue: "")
  final String? state;

  @JsonKey(name: "vehicle_maker_description", defaultValue: "")
  final String? vehicleMakerDescription;

  @JsonKey(name: "vehicle_fuel_description", defaultValue: "")
  final String? vehicleFuelDescription;

  @JsonKey(name: "city", defaultValue: "")
  final String? city;

  @JsonKey(name: "rc_registration_location", defaultValue: "")
  final String? rcRegistrationLocation;

  @JsonKey(name: "vehicle_color", defaultValue: "")
  final String? vehicleColor;

  @JsonKey(name: "rc_expiry_date", defaultValue: "")
  final String? rcExpiryDate;

  @JsonKey(name: "rc_tax_upto", defaultValue: "")
  final String? rcTaxUpto;

  @JsonKey(name: "rc_fit_upto", defaultValue: "")
  final String? rcFitUpto;

  @JsonKey(name: "vehicle_owner_number", defaultValue: "")
  final String? vehicleOwnerNumber;

  @JsonKey(name: "rc_registration_date", defaultValue: "")
  final String? rcRegistrationDate;

  @JsonKey(name: "vehicle_manufactured_date", defaultValue: "")
  final String? vehicleManufacturedDate;

  @JsonKey(name: "vehicle_make_model", defaultValue: "")
  final String? vehicleMakeModel;

  @JsonKey(name: "financer", defaultValue: "")
  final String? financer;

  @JsonKey(name: "pdf_profile_file", defaultValue: "")
  final String? pdfProfileFile;

  VerifyVahanResultsData(
      {this.insurance,
      this.financer,
      this.rcEngineNumber,
      this.rcChassisNumber,
      this.ownerName,
      this.state,
      this.rcRegistrationLocation,
      this.vehicleMakerDescription,
      this.vehicleFuelDescription,
      this.city,
      this.vehicleColor,
      this.rcExpiryDate,
      this.rcFitUpto,
      this.vehicleOwnerNumber,
      this.rcRegistrationDate,
      this.vehicleManufacturedDate,
      this.vehicleMakeModel,
      this.rcTaxUpto,
      this.pdfProfileFile});

  factory VerifyVahanResultsData.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanResultsDataFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanResultsDataToJson(this);
}

@JsonSerializable()
class VerifyVahanInsuranceData {
  @JsonKey(name: "company", defaultValue: "")
  final String? company;

  @JsonKey(name: "expiry_date", defaultValue: "")
  final String? expiryDate;

  @JsonKey(name: "policy_number", defaultValue: "")
  final String? policyNumber;

  VerifyVahanInsuranceData({this.company, this.expiryDate, this.policyNumber});

  factory VerifyVahanInsuranceData.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanInsuranceDataFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanInsuranceDataToJson(this);
}
