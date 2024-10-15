import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";



part "vahan_verify_res.g.dart";

@JsonSerializable()
class VahanVerifyRes {
  VahanVerifyRes({
    required this.status,
    this.data,
    this.errorResponse,
  });

  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final List<VahanResData>? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory VahanVerifyRes.fromJson(Map<String, dynamic> json) =>
      _$VahanVerifyResFromJson(json);

  Map<String, dynamic> toJson() => _$VahanVerifyResToJson(this);
}

@JsonSerializable()
class VahanResData {
  VahanResData({
    required this.action,
    required this.createdAt,
    required this.completedAt,
    required this.groupId,
    required this.requestId,
    required this.type,
    required this.taskId,
    required this.status,
    required this.result,
  });

  @JsonKey(name: "action")
  final String? action;
  @JsonKey(name: "created_at")
  final String? createdAt;
  @JsonKey(name: "completed_at")
  final String? completedAt;
  @JsonKey(name: "group_id")
  final String? groupId;
  @JsonKey(name: "request_id")
  final String? requestId;
  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "task_id")
  final String? taskId;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "result")
  final ResultData result;

  factory VahanResData.fromJson(Map<String, dynamic> json) =>
      _$VahanResDataFromJson(json);

  Map<String, dynamic> toJson() => _$VahanResDataToJson(this);
}

@JsonSerializable()
class ResultData {
  ResultData({
    required this.extractionOutput,
  });

  @JsonKey(name: "extraction_output")
  final ExtractionOutput extractionOutput;

  factory ResultData.fromJson(Map<String, dynamic> json) =>
      _$ResultDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResultDataToJson(this);
}

@JsonSerializable()
class ExtractionOutput {
  ExtractionOutput(
      {required this.nocValidUpto,
      required this.seatingCapacity,
      required this.registrationNumber,
      required this.fitnessUpto,
      required this.variant,
      required this.npermitUpto,
      required this.manufacturerModel,
      required this.standingCapacity,
      required this.status,
      required this.isFinanced,
      required this.statusMessage,
      required this.numberOfCylinder,
      required this.colour,
      required this.pucValidUpto,
      required this.vehicleClass,
      required this.permanentAddress,
      required this.permitNo,
      required this.fatherName,
      required this.statusVerfyDate,
      required this.mYManufacturing,
      required this.registrationDate,
      required this.grossVehicleWeight,
      required this.registeredPlace,
      required this.permitValidityUpto,
      required this.insurancePolicyNo,
      required this.nocDetails,
      required this.npermitIssuedBy,
      required this.sleeperCapacity,
      required this.currentAddress,
      required this.statusVerification,
      required this.permitType,
      required this.nocStatus,
      required this.maskedName,
      required this.fuelType,
      required this.permitValidityFrom,
      required this.ownerName,
      required this.pucNumber,
      required this.ownerMobileNo,
      required this.blacklistStatus,
      required this.manufacturer,
      required this.permitIssueDate,
      required this.engineNumber,
      required this.chassisNumber,
      required this.mvTaxUpto,
      required this.bodyType,
      required this.unladdenWeight,
      required this.insuranceName,
      required this.ownerSerialNumber,
      required this.vehicleCategory,
      required this.nocIssueDate,
      required this.npermitNo,
      required this.cubicCapacity,
      required this.normsType,
      required this.state,
      required this.insuranceValidity,
      required this.financer,
      required this.wheelbase});

  @JsonKey(name: "noc_valid_upto")
  final String? nocValidUpto;
  @JsonKey(name: "registration_number")
  final String? registrationNumber;
  @JsonKey(name: "seating_capacity")
  final String? seatingCapacity;
  @JsonKey(name: "fitness_upto")
  final String? fitnessUpto;
  @JsonKey(name: "variant")
  final String? variant;
  @JsonKey(name: "npermit_upto")
  final String? npermitUpto;
  @JsonKey(name: "manufacturer_model")
  final String? manufacturerModel;
  @JsonKey(name: "standing_capacity")
  final String? standingCapacity;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "is_financed")
  final String? isFinanced;
  @JsonKey(name: "status_message")
  final String? statusMessage;
  @JsonKey(name: "number_of_cylinder")
  final String? numberOfCylinder;
  @JsonKey(name: "colour")
  final String? colour;
  @JsonKey(name: "puc_valid_upto")
  final String? pucValidUpto;
  @JsonKey(name: "vehicle_class")
  final String? vehicleClass;
  @JsonKey(name: "permanent_address")
  final String? permanentAddress;
  @JsonKey(name: "permit_no")
  final String? permitNo;
  @JsonKey(name: "father_name")
  final String? fatherName;
  @JsonKey(name: "status_verfy_date")
  final String? statusVerfyDate;
  @JsonKey(name: "m_y_manufacturing")
  final String? mYManufacturing;
  @JsonKey(name: "registration_date")
  final String? registrationDate;
  @JsonKey(name: "gross_vehicle_weight")
  final String? grossVehicleWeight;
  @JsonKey(name: "registered_place")
  final String? registeredPlace;
  @JsonKey(name: "permit_validity_upto")
  final String? permitValidityUpto;
  @JsonKey(name: "insurance_policy_no")
  final String? insurancePolicyNo;
  @JsonKey(name: "noc_details")
  final String? nocDetails;
  @JsonKey(name: "npermit_issued_by")
  final String? npermitIssuedBy;
  @JsonKey(name: "sleeper_capacity")
  final String? sleeperCapacity;
  @JsonKey(name: "current_address")
  final String? currentAddress;
  @JsonKey(name: "status_verification")
  final String? statusVerification;
  @JsonKey(name: "permit_type")
  final String? permitType;
  @JsonKey(name: "noc_status")
  final String? nocStatus;
  @JsonKey(name: "masked_name")
  final String? maskedName;
  @JsonKey(name: "fuel_type")
  final String? fuelType;
  @JsonKey(name: "permit_validity_from")
  final String? permitValidityFrom;
  @JsonKey(name: "owner_name")
  final String? ownerName;
  @JsonKey(name: "puc_number")
  final String? pucNumber;
  @JsonKey(name: "owner_mobile_no")
  final String? ownerMobileNo;
  @JsonKey(name: "blacklist_status")
  final String? blacklistStatus;
  @JsonKey(name: "manufacturer")
  final String? manufacturer;
  @JsonKey(name: "permit_issue_date")
  final String? permitIssueDate;
  @JsonKey(name: "engine_number")
  final String? engineNumber;
  @JsonKey(name: "chassis_number")
  final String? chassisNumber;
  @JsonKey(name: "mv_tax_upto")
  final String? mvTaxUpto;
  @JsonKey(name: "body_type")
  final String? bodyType;
  @JsonKey(name: "unladden_weight")
  final String? unladdenWeight;
  @JsonKey(name: "insurance_name")
  final String? insuranceName;
  @JsonKey(name: "owner_serial_number")
  final String? ownerSerialNumber;
  @JsonKey(name: "vehicle_category")
  final String? vehicleCategory;
  @JsonKey(name: "noc_issue_date")
  final String? nocIssueDate;
  @JsonKey(name: "npermit_no")
  final String? npermitNo;
  @JsonKey(name: "cubic_capacity")
  final String? cubicCapacity;
  @JsonKey(name: "norms_type")
  final String? normsType;
  @JsonKey(name: "state")
  final String? state;
  @JsonKey(name: "insurance_validity")
  final String? insuranceValidity;
  @JsonKey(name: "financer")
  final String? financer;
  @JsonKey(name: "wheelbase")
  final String? wheelbase;

  factory ExtractionOutput.fromJson(Map<String, dynamic> json) =>
      _$ExtractionOutputFromJson(json);

  Map<String, dynamic> toJson() => _$ExtractionOutputToJson(this);
}
