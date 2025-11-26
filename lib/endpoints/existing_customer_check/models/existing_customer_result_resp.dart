import "package:json_annotation/json_annotation.dart";

part "existing_customer_result_resp.g.dart";

@JsonSerializable()
class ExistingCustomerResultResp {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "data")
  final EccResultData? data;

  ExistingCustomerResultResp({
    this.status,
    this.data,
  });

  factory ExistingCustomerResultResp.fromJson(Map<String, dynamic> json) {
    return _$ExistingCustomerResultRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ExistingCustomerResultRespToJson(this);
  }
}

@JsonSerializable()
class EccResultData {
  @JsonKey(name: "customerDetails")
  final List<CustomerDetails>? customerDetails;
  @JsonKey(name: "customerType")
  final List<String>? customerType;
  @JsonKey(name: "nocStatus")
  final String? nocStatus;
  EccResultData({
    this.customerDetails,
    this.customerType,
    this.nocStatus,
  });

  factory EccResultData.fromJson(Map<String, dynamic> json) {
    return _$EccResultDataFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$EccResultDataToJson(this);
  }
}

@JsonSerializable()
class CustomerDetails {
  @JsonKey(name: "customerId", defaultValue: "")
  final String? customerId;
  @JsonKey(name: "customerType", defaultValue: "")
  final String? customerType;
  @JsonKey(name: "customerName", defaultValue: "")
  final String? customerName;
  @JsonKey(name: "mobileNo", defaultValue: "")
  final String? mobileNo;
  @JsonKey(name: "aadharCardNo", defaultValue: "")
  final String? aadharCardNo;
  @JsonKey(name: "panCardNo", defaultValue: "")
  final String? panCardNo;
  @JsonKey(name: "roleInExistingContract", defaultValue: "")
  final String? roleInExistingContract;
  @JsonKey(name: "registrationNumber", defaultValue: "")
  final String? registrationNumber;
  @JsonKey(name: "assetName", defaultValue: "")
  final String? assetName;
  @JsonKey(name: "kycCompliant", defaultValue: "")
  final String? kycCompliant;
  @JsonKey(name: "dateOfBirth", defaultValue: "")
  final String? dateOfBirth;
  @JsonKey(name: "gender", defaultValue: "")
  final String? gender;
  @JsonKey(name: "customerEligibility", defaultValue: "")
  final String? customerEligibility;
  @JsonKey(name: "contractNumber", defaultValue: "")
  final String? contractNumber;
  @JsonKey(name: "txnAmt")
  final double? txnAmt;
  @JsonKey(name: "txnAmt12Mon")
  final double? txnAmt12Mon;
  @JsonKey(name: "bankAccCustomerName")
  final String? bankAccCustomerName;
  @JsonKey(name: "debitAccountNo", defaultValue: "")
  final String? debitAccountNo;
  @JsonKey(name: "bankName", defaultValue: "")
  final String? bankName;
  @JsonKey(name: "beneficiaryName", defaultValue: "")
  final String? beneficiaryName;
  @JsonKey(name: "bankAccount", defaultValue: "")
  final String? bankAccount;
  @JsonKey(name: "eccSelectedAs", defaultValue: "")
  final String? eccSelectedAs;
  @JsonKey(name: "addressDetails")
  final List<AddressDetails>? addressDetails;
  @JsonKey(name: "contractType", defaultValue: "")
  final String? contractType;
  @JsonKey(name: "contractStatus", defaultValue: "")
  final String? contractStatus;

  CustomerDetails(
      {this.customerId,
      this.customerType,
      this.customerName,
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
      this.contractNumber,
      this.txnAmt,
      this.txnAmt12Mon,
      this.bankAccCustomerName,
      this.debitAccountNo,
      this.bankName,
      this.beneficiaryName,
      this.bankAccount,
      this.eccSelectedAs,
      this.addressDetails,
      this.contractType,
      this.contractStatus});

  factory CustomerDetails.fromJson(Map<String, dynamic> json) {
    return _$CustomerDetailsFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CustomerDetailsToJson(this);
  }
}

@JsonSerializable()
class AddressDetails {
  @JsonKey(name: "pinCode", defaultValue: "")
  final String? pinCode;
  @JsonKey(name: "townOrCityOrVillage", defaultValue: "")
  final String? townOrCityOrVillage;
  @JsonKey(name: "addressType", defaultValue: "")
  final String? addressType;
  @JsonKey(name: "taluk", defaultValue: "")
  final String? taluk;
  @JsonKey(name: "district", defaultValue: "")
  final String? district;
  @JsonKey(name: "state", defaultValue: "")
  final String? state;

  AddressDetails({
    this.pinCode,
    this.townOrCityOrVillage,
    this.addressType,
    this.taluk,
    this.district,
    this.state,
  });

  factory AddressDetails.fromJson(Map<String, dynamic> json) {
    return _$AddressDetailsFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$AddressDetailsToJson(this);
  }
}
