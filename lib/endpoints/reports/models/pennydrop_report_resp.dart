import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";
part "pennydrop_report_resp.g.dart";

@JsonSerializable()
class PennydropReportResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  List<PennydropReportData>? data;

  PennydropReportResponse(
      {required this.status, required this.data, this.errorResponse});

  factory PennydropReportResponse.fromJson(Map<String, dynamic> json) {
    return _$PennydropReportResponseFromJson(json);
  }
}

@JsonSerializable()
class PennydropReportData {
  @JsonKey(name: "loanApplicationId")
  String? loanApplicationId;

  @JsonKey(name: "repayerPersona")
  String? repayerPersona;

  @JsonKey(name: "verificationMethod")
  String? verificationMethod;

  @JsonKey(name: "accountVerificationToolStatus")
  String? accountVerificationToolStatus;

  @JsonKey(name: "accountHolderName")
  String? accountHolderName;

  @JsonKey(name: "accountNumber")
  String? accountNumber;

  @JsonKey(name: "accountType")
  String? accountType;

  @JsonKey(name: "bankName")
  String? bankName;

  @JsonKey(name: "ifscCode")
  String? ifscCode;

  @JsonKey(name: "nameMatchResult")
  String? nameMatchResult;

  @JsonKey(name: "nameMatchStrength")
  String? nameMatchStrength;

  @JsonKey(name: "verifiedAccountHolderName")
  String? verifiedAccountHolderName;

  @JsonKey(name: "accountVerificationState")
  String? accountVerificationState;

  @JsonKey(name: "bankTransactionResponse")
  String? bankTransactionResponse;

  @JsonKey(name: "statusCode")
  String? statusCode;

  @JsonKey(name: "bankAccountStatus")
  String? bankAccountStatus;

  @JsonKey(name: "bankTransactionRrn")
  String? bankTransactionRrn;

  @JsonKey(name: "bankTransactionStatus")
  String? bankTransactionStatus;

  @JsonKey(name: "fromCache")
  String? fromCache;

  @JsonKey(name: "dateTimeStamp")
  String? dateTimeStamp;

  @JsonKey(name: "accountVerified")
  bool? accountVerified;

  PennydropReportData({
    required this.loanApplicationId,
    required this.repayerPersona,
    required this.verificationMethod,
    required this.accountVerificationToolStatus,
    required this.accountHolderName,
    required this.accountNumber,
    required this.accountType,
    required this.bankName,
    required this.ifscCode,
    required this.nameMatchResult,
    required this.verifiedAccountHolderName,
    required this.accountVerificationState,
    required this.bankTransactionResponse,
    required this.statusCode,
    required this.bankAccountStatus,
    required this.bankTransactionRrn,
    required this.bankTransactionStatus,
    required this.fromCache,
    required this.dateTimeStamp,
    required this.accountVerified,
  });


  factory PennydropReportData.fromJson(Map<String, dynamic> json) {
    return _$PennydropReportDataFromJson(json);
  }
}
