import "package:json_annotation/json_annotation.dart";

part "kyc_loan_application_req.g.dart";

@JsonSerializable(includeIfNull: false)
class KycLoanApplicationReq {
  final String customerId;
  final String applicationId;
  final PanDetails pan;
  final ProofOfAddress poa;
  final ProofOfIdentity poi;
  final bool isForm60;

  KycLoanApplicationReq(
      {required this.customerId,
      required this.applicationId,
      required this.pan,
      required this.poa,
      required this.poi,
      required this.isForm60});

  factory KycLoanApplicationReq.fromJson(Map<String, dynamic> json) =>
      _$KycLoanApplicationReqFromJson(json);

  Map<String, dynamic> toJson() => _$KycLoanApplicationReqToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ProofOfIdentity {
  final String type;
  final String poiNumber;
  final CustomerInfo customerInfo;
  final String? poiDocument;
  final String? poiValidity;
  final String? dob;
  final bool? isOsv;

  ProofOfIdentity(
      {required this.type,
      required this.poiNumber,
      required this.customerInfo,
      this.poiValidity,
      this.poiDocument,
      this.isOsv,
      this.dob});

  factory ProofOfIdentity.fromJson(Map<String, dynamic> json) =>
      _$ProofOfIdentityFromJson(json);

  Map<String, dynamic> toJson() => _$ProofOfIdentityToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ProofOfAddress {
  final String type;
  final CustomerInfo? customerInfo;
  final String poaNumber;
  final String? poaDocument;
  final String? poaValidity;
  final String? poaDob;
  final String? poaFileNumber;
  final bool? isOsv;

  ProofOfAddress({
    required this.type,
    this.customerInfo,
    required this.poaNumber,
    this.poaValidity,
    this.poaDocument,
    this.isOsv,
    this.poaDob,
    this.poaFileNumber,
  });

  factory ProofOfAddress.fromJson(Map<String, dynamic> json) =>
      _$ProofOfAddressFromJson(json);

  Map<String, dynamic> toJson() => _$ProofOfAddressToJson(this);
}

@JsonSerializable(includeIfNull: false)
class PanDetails {
  final String? panNumber;

  PanDetails({this.panNumber});

  factory PanDetails.fromJson(Map<String, dynamic> json) =>
      _$PanDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$PanDetailsToJson(this);
}

@JsonSerializable()
class CustomerInfo {
  final String token;
  final String name;
  final String gender;
  final String dob;
  final String pinCode;
  final String address;
  final String? code;
  final String? ts;
  final String? txn;
  final String? photo;

  CustomerInfo({
    required this.token,
    required this.name,
    required this.gender,
    required this.dob,
    required this.pinCode,
    required this.address,
    this.txn,
    this.code,
    this.ts,
    this.photo,
  });

  factory CustomerInfo.fromJson(Map<String, dynamic> json) =>
      _$CustomerInfoFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerInfoToJson(this);
}
