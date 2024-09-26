import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/existing_customer_check/models/existing_customer_result_resp.dart";

part "existing_customer_check_save_req.g.dart";

@JsonSerializable()
class ExistingCustomerCheckSaveRequest {
  @JsonKey(name: "contractType")
  final String? contractType;

  @JsonKey(name: "searchParameterType")
  final String? searchParameterType;

  @JsonKey(name: "searchParameterValue")
  final String? searchParameterValue;

  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "persona")
  final String persona;

  @JsonKey(name: "customerType")
  final String customerType;

  @JsonKey(name: "eccCustomerDetails")
  final List<EccCustomerDetails>? eccCustomerDetails;

  ExistingCustomerCheckSaveRequest(
    this.contractType,
    this.searchParameterType,
    this.searchParameterValue,
    this.leadId,
    this.persona,
    this.customerType,
    this.eccCustomerDetails,
  );

  factory ExistingCustomerCheckSaveRequest.fromJson(
          Map<String, dynamic> json) =>
      _$ExistingCustomerCheckSaveRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ExistingCustomerCheckSaveRequestToJson(this);
}

@JsonSerializable()
class EccCustomerDetails {
  @JsonKey(name: "customerType")
  late String? customerType;
  @JsonKey(name: "customerId")
  late String? customerId;
  @JsonKey(name: "customerName")
  late String? customerName;
  @JsonKey(name: "contractNumber")
  late String? contractNumber;
  @JsonKey(name: "mobileNo")
  late String? mobileNo;
  @JsonKey(name: "aadharCardNo")
  late String? aadharCardNo;
  @JsonKey(name: "panCardNo")
  late String? panCardNo;
  @JsonKey(name: "roleInExistingContract")
  late String? roleInExistingContract;
  @JsonKey(name: "registrationNumber")
  late String? registrationNumber;
  @JsonKey(name: "assetName")
  late String? assetName;
  @JsonKey(name: "kycCompliant")
  late String? kycCompliant;
  @JsonKey(name: "dateOfBirth")
  late String? dateOfBirth;
  @JsonKey(name: "gender")
  late String? gender;
  @JsonKey(name: "customerEligibility")
  late bool? customerEligibility;
  @JsonKey(name: "txnAmt")
  late double? txnAmt;
  @JsonKey(name: "txnAmt12Mon")
  late double? txnAmt12Mon;
  @JsonKey(name: "bankAccCustomerName")
  late String? bankAccCustomerName;
  @JsonKey(name: "debitAccountNo")
  late String? debitAccountNo;
  @JsonKey(name: "bankName")
  late String? bankName;
  @JsonKey(name: "beneficiaryName")
  late String? beneficiaryName;
  @JsonKey(name: "bankAccount")
  late String? bankAccount;
  @JsonKey(name: "addressDetails")
  final List<EccAddressDetails>? addressDetails;
  EccCustomerDetails(
      {required this.customerType,
      required this.customerId,
      required this.customerName,
      required this.contractNumber,
      required this.mobileNo,
      required this.aadharCardNo,
      required this.panCardNo,
      required this.roleInExistingContract,
      required this.registrationNumber,
      required this.assetName,
      required this.kycCompliant,
      required this.dateOfBirth,
      required this.gender,
      required this.customerEligibility,
      required this.txnAmt,
      required this.txnAmt12Mon,
      required this.bankAccCustomerName,
      required this.debitAccountNo,
      required this.bankName,
      required this.beneficiaryName,
      required this.bankAccount,
      required this.addressDetails});
  factory EccCustomerDetails.fromJson(Map<String, dynamic> json) =>
      _$EccCustomerDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$EccCustomerDetailsToJson(this);
}

@JsonSerializable()
class EccAddressDetails {
  @JsonKey(name: "pinCode")
  late String? pinCode;
  @JsonKey(name: "townOrCityOrVillage")
  late String? townOrCityOrVillage;
  @JsonKey(name: "addressType")
  late String? addressType;
  @JsonKey(name: "taluk")
  late String? taluk;
  @JsonKey(name: "district")
  late String? district;
  @JsonKey(name: "state")
  late String? state;
  EccAddressDetails({
    required this.pinCode,
    required this.townOrCityOrVillage,
    required this.addressType,
    required this.taluk,
    required this.district,
    required this.state,
  });
  factory EccAddressDetails.fromJson(Map<String, dynamic> json) =>
      _$EccAddressDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$EccAddressDetailsToJson(this);
}
