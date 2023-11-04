import "package:json_annotation/json_annotation.dart";

part "create_customer_req.g.dart";

@JsonSerializable()
class CreateCustomerReq {
  @JsonKey(name: "firstName")
  late String firstName;

  @JsonKey(name: "middleName")
  late String middleName;

  @JsonKey(name: "lastName")
  late String lastName;

  @JsonKey(name: "mobileNumber")
  late String mobileNumber;

  @JsonKey(name: "gender")
  late String gender;

  @JsonKey(name: "isFinancialIncomeIncluded")
  late bool? isFinancialIncomeIncluded;

  @JsonKey(name: "customerType")
  late String customerType;

  CreateCustomerReq(
      {required this.firstName,
      this.middleName = "",
      required this.lastName,
      required this.mobileNumber,
      required this.gender,
      this.isFinancialIncomeIncluded,
      required this.customerType});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CreateCustomerReq &&
          runtimeType == other.runtimeType &&
          firstName == other.firstName &&
          middleName == other.middleName &&
          lastName == other.lastName &&
          mobileNumber == other.mobileNumber &&
          gender == other.gender &&
          isFinancialIncomeIncluded == other.isFinancialIncomeIncluded &&
          customerType == other.customerType;

  @override
  int get hashCode =>
      firstName.hashCode ^
      middleName.hashCode ^
      lastName.hashCode ^
      mobileNumber.hashCode ^
      gender.hashCode ^
      isFinancialIncomeIncluded.hashCode ^
      customerType.hashCode;

  factory CreateCustomerReq.fromJson(Map<String, dynamic> json) =>
      _$CreateCustomerReqFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCustomerReqToJson(this);
}
