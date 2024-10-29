import "package:json_annotation/json_annotation.dart";
import "../../../common/error_response.dart";

part "verify_vahan_resp_zoop.g.dart";

@JsonSerializable()
class VerifyVahanRespZoop {
  VerifyVahanRespZoop({required this.status, this.data, this.errorResponse});

  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final VerifyVahanDataZoop? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  factory VerifyVahanRespZoop.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanRespZoopFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanRespZoopToJson(this);
}

@JsonSerializable()
class VerifyVahanDataZoop {
  @JsonKey(name: "serialNo", defaultValue: "")
  final String? serialNo;
  @JsonKey(name: "chassisNo", defaultValue: "")
  final String? chassisNo;
  @JsonKey(name: "engineNumber", defaultValue: "")
  final String? engineNumber;
  @JsonKey(name: "result",)
  ResultZoop? result;

  VerifyVahanDataZoop({this.serialNo, this.chassisNo, this.engineNumber,this.result});

  factory VerifyVahanDataZoop.fromJson(Map<String, dynamic> json) =>
      _$VerifyVahanDataZoopFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyVahanDataZoopToJson(this);
}

@JsonSerializable()
class ResultZoop {
  @JsonKey(name: "financer",)
  String? financer;
  @JsonKey(name: "user_name",)
  String? userName;
  @JsonKey(name: "rc_chassis_number",)
  String? rcChassisNumber;
  @JsonKey(name: "vehicle_financed",)
  String? vehicleFinanced;
  @JsonKey(name: "vehicle_make_model",)
  String? vehicleMakeModel;
  @JsonKey(name: "vehicle_maker_description",)
  String? manufacture;
  @JsonKey(name: "hypothecationAvailable",)
  bool? hypothecationAvailable;
  @JsonKey(name: "documentId",)
  String? documentId;
  @JsonKey(name: "pdf_profile_file",)
  String? pdfProfileFile;

  ResultZoop(
      {
        this.rcChassisNumber,
        this.financer,
        this.userName,
        this.manufacture,
        this.hypothecationAvailable,
        this.documentId,
        this.pdfProfileFile,
        this.vehicleFinanced});

  factory ResultZoop.fromJson(Map<String, dynamic> json) => _$ResultZoopFromJson(json);

  Map<String, dynamic> toJson() => _$ResultZoopToJson(this);
}
