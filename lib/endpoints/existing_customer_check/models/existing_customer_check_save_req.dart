import "package:json_annotation/json_annotation.dart";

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
  final String? leadId;
  @JsonKey(name: "persona")
  final String? persona;
  @JsonKey(name: "customerType")
  final String? customerType;
  @JsonKey(name: "eccCustomerDetails")
  final List<EccCustomerDetails>? eccCustomerDetails;

  ExistingCustomerCheckSaveRequest({
    this.contractType,
    this.searchParameterType,
    this.searchParameterValue,
    this.leadId,
    this.persona,
    this.customerType,
    this.eccCustomerDetails,
  });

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
  @JsonKey(name: "eccSelectedAs")
  late String? eccSelectedAs;
  @JsonKey(name: "addressDetails")
  final List<EccAddressDetails>? addressDetails;
  @JsonKey(name: "firstName")
  late String? firstName;
  @JsonKey(name: "lastName")
  late String? lastName;
  @JsonKey(name: "isFinancialIncomeIncluded")
  late bool? isFinancialIncomeIncluded;
  @JsonKey(name: "middleName")
  late String? middleName;
  @JsonKey(name: "contractStatus")
  late String? contractStatus;

  EccCustomerDetails(
      {this.customerType,
      this.customerId,
      this.customerName,
      this.contractNumber,
      this.mobileNo,
      this.aadharCardNo,
      this.panCardNo,
      this.roleInExistingContract,
      this.registrationNumber,
      this.assetName,
      this.kycCompliant,
      this.dateOfBirth,
      this.gender,
      this.customerEligibility,
      this.txnAmt,
      this.txnAmt12Mon,
      this.bankAccCustomerName,
      this.debitAccountNo,
      this.bankName,
      this.beneficiaryName,
      this.bankAccount,
      this.eccSelectedAs,
      this.addressDetails,
      this.firstName,
      this.lastName,
      this.isFinancialIncomeIncluded,
      this.middleName,
      this.contractStatus});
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
