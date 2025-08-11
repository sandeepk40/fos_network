import "package:flutter/foundation.dart";
import "package:json_annotation/json_annotation.dart";

part "mls_req.g.dart";

@JsonSerializable()
class MlsReq {
  @JsonKey(name: "mlsSelected")
  late bool? mlsSelected;

  @JsonKey(name: "masSelected")
  late bool? masSelected;

  @JsonKey(name: "mls")
  late Mls? mls;

  @JsonKey(name: "mas")
  late Mas? mas;

  MlsReq(
      {required this.mls,
      required this.mas,
      required this.masSelected,
      required this.mlsSelected});

  factory MlsReq.fromJson(Map<String, dynamic> json) => _$MlsReqFromJson(json);

  Map<String, dynamic> toJson() => _$MlsReqToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MlsReq && mas == other.mas && mls == other.mls;
  }

  @override
  String toString() {
    return "mls: {$mls}, mas: {$mas}";
  }

  @override
  // TODO: implement hashCode
  int get hashCode => mls.hashCode ^ mas.hashCode;
}

@JsonSerializable()
class Mls {
  @JsonKey(name: "nominee")
  late Nominee nominee;

  @JsonKey(name: "addInsuranceToLoan")
  late bool addInsuranceToLoan;

  @JsonKey(name: "premium")
  late double? premium;

  @JsonKey(name: "tenure")
  late int? tenure;

  @JsonKey(name: "financeAmount")
  late double? financeAmount;

  @JsonKey(name: "applicantType")
  late String? applicantType;

  @JsonKey(name: "insuranceCompany", defaultValue: "")
  late String? insuranceCompany;

  @JsonKey(name: "miblProduct", defaultValue: "")
  late String? miblProduct;

  @JsonKey(name: "product", defaultValue: "")
  late String? product;

  @JsonKey(name: "customerAge", defaultValue: 0)
  late int? customerAge;

  @JsonKey(name: "ihmCode", defaultValue: "")
  late String? ihmCode;

  @JsonKey(name: "glCode", defaultValue: "")
  late String? glCode;

  @JsonKey(name: "nonIhmCode", defaultValue: "")
  late String? nonIhmCode;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Mls &&
            other.nominee == nominee &&
            other.addInsuranceToLoan == addInsuranceToLoan &&
            other.premium == premium &&
            other.tenure == tenure &&
            other.financeAmount == financeAmount &&
            other.product == product &&
            other.customerAge == customerAge &&
            other.insuranceCompany == insuranceCompany &&
            other.nonIhmCode == nonIhmCode &&
            other.miblProduct == miblProduct &&
            other.ihmCode == ihmCode &&
            other.glCode == glCode &&
            other.applicantType == applicantType;
  }

  Mls({
    required this.nominee,
    required this.addInsuranceToLoan,
    this.premium,
    this.financeAmount,
    this.tenure,
    this.applicantType,
    this.customerAge,
    this.glCode,
    this.ihmCode,
    this.insuranceCompany,
    this.miblProduct,
    this.nonIhmCode,
    this.product,
  });

  factory Mls.fromJson(Map<String, dynamic> json) => _$MlsFromJson(json);

  Map<String, dynamic> toJson() => _$MlsToJson(this);

  @override
  String toString() {
    return "{Nominee: {$nominee}, premium: $premium, addInsuranceToLoan: $addInsuranceToLoan, tenure: $tenure, financeAmount: $financeAmount, applicantType: $applicantType, glCode: $glCode, ihmCode: $ihmCode, miblProduct: $miblProduct, nonIhmCode: $nonIhmCode, insuranceCompany: $insuranceCompany, customerAge: $customerAge, product: $product}";
  }

  @override
  // TODO: implement hashCode
  int get hashCode =>
      nominee.hashCode ^ addInsuranceToLoan.hashCode ^ premium.hashCode;
}

@JsonSerializable()
class Mas {
  @JsonKey(name: "policy")
  late Policy policy;

  @JsonKey(name: "insured")
  late List<MasInsured> insured;

  @JsonKey(name: "nominee")
  late Nominee nominee;

  @JsonKey(name: "addInsuranceToLoan")
  late bool addInsuranceToLoan;

  @JsonKey(name: "premium")
  late double? premium;

  @JsonKey(name: "tenure")
  late int? tenure;

  @JsonKey(name: "financeAmount")
  late double? financeAmount;

  @JsonKey(name: "insuranceCompany", defaultValue: "")
  late String? insuranceCompany;

  @JsonKey(name: "miblProduct", defaultValue: "")
  late String? miblProduct;

  @JsonKey(name: "product", defaultValue: "")
  late String? product;

  @JsonKey(name: "customerAge", defaultValue: 0)
  late int? customerAge;

  @JsonKey(name: "ihmCode", defaultValue: "")
  late String? ihmCode;

  @JsonKey(name: "glCode", defaultValue: "")
  late String? glCode;

  @JsonKey(name: "nonIhmCode", defaultValue: "")
  late String? nonIhmCode;

  Mas({
    required this.policy,
    required this.insured,
    required this.nominee,
    required this.addInsuranceToLoan,
    this.premium,
    this.tenure,
    this.financeAmount,
    this.customerAge,
    this.glCode,
    this.ihmCode,
    this.insuranceCompany,
    this.miblProduct,
    this.nonIhmCode,
    this.product,
  });

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Mas &&
            other.nominee == nominee &&
            other.addInsuranceToLoan == addInsuranceToLoan &&
            other.premium == premium &&
            listEquals(other.insured, insured) &&
            other.policy == policy &&
            other.product == product &&
            other.customerAge == customerAge &&
            other.insuranceCompany == insuranceCompany &&
            other.nonIhmCode == nonIhmCode &&
            other.miblProduct == miblProduct &&
            other.ihmCode == ihmCode &&
            other.glCode == glCode &&
            other.financeAmount == financeAmount;
  }

  @override
  String toString() {
    return "{Nominee: {$nominee}, premium: $premium, addInsuranceToLoan: $addInsuranceToLoan, insured: $insured, policy: $policy, tenure: $tenure, financeAmount: $financeAmount, glCode: $glCode, ihmCode: $ihmCode, miblProduct: $miblProduct, nonIhmCode: $nonIhmCode, insuranceCompany: $insuranceCompany, customerAge: $customerAge, product: $product}";
  }

  factory Mas.fromJson(Map<String, dynamic> json) => _$MasFromJson(json);

  Map<String, dynamic> toJson() => _$MasToJson(this);

  @override
  // TODO: implement hashCode
  int get hashCode =>
      nominee.hashCode ^
      addInsuranceToLoan.hashCode ^
      premium.hashCode ^
      insured.hashCode ^
      policy.hashCode;
}

@JsonSerializable()
class Nominee {
  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "gender")
  late String gender;

  @JsonKey(name: "relationWithApplicant")
  late String relationWithApplicant;

  @JsonKey(name: "dob")
  late String dob;

  Nominee({
    required this.name,
    required this.gender,
    required this.relationWithApplicant,
    required this.dob,
  });

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Nominee &&
            other.gender == gender &&
            other.relationWithApplicant == relationWithApplicant &&
            other.name == name &&
            other.dob == dob;
  }

  @override
  String toString() {
    return "name: $name, gender: $gender, dob: $dob, relationWithApplicant: $relationWithApplicant";
  }

  factory Nominee.fromJson(Map<String, dynamic> json) =>
      _$NomineeFromJson(json);

  Map<String, dynamic> toJson() => _$NomineeToJson(this);

  @override
  // TODO: implement hashCode
  int get hashCode =>
      name.hashCode ^
      gender.hashCode ^
      dob.hashCode ^
      relationWithApplicant.hashCode;
}

@JsonSerializable()
class MasInsured {
  @JsonKey(name: "insuredName")
  late String insuredName;

  @JsonKey(name: "insuredGender")
  late String insuredGender;

  @JsonKey(name: "relationWithApplicant")
  late String relationWithApplicant;

  @JsonKey(name: "dob")
  late String dob;

  @JsonKey(name: "insuredType")
  late String insuredType;

  MasInsured({
    required this.insuredName,
    required this.insuredGender,
    required this.relationWithApplicant,
    required this.dob,
    required this.insuredType,
  });

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MasInsured &&
            other.insuredName == insuredName &&
            other.insuredGender == insuredGender &&
            other.relationWithApplicant == relationWithApplicant &&
            other.insuredType == insuredType &&
            other.dob == dob;
  }

  @override
  String toString() {
    return "{insuredName: $insuredName, insuredType: $insuredType, insuredGender: $insuredGender,dob: $dob, relationWithApplicant: $relationWithApplicant}";
  }

  factory MasInsured.fromJson(Map<String, dynamic> json) =>
      _$MasInsuredFromJson(json);

  Map<String, dynamic> toJson() => _$MasInsuredToJson(this);

  @override
  // TODO: implement hashCode
  int get hashCode =>
      insuredType.hashCode ^
      insuredGender.hashCode ^
      insuredGender.hashCode ^
      dob.hashCode ^
      relationWithApplicant.hashCode;
}

@JsonSerializable()
class Policy {
  @JsonKey(name: "comboPremiumId")
  late String comboPremiumId;

  Policy({required this.comboPremiumId});

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Policy && other.comboPremiumId == comboPremiumId;
  }

  @override
  String toString() {
    return "comboPremium: $comboPremiumId";
  }

  factory Policy.fromJson(Map<String, dynamic> json) => _$PolicyFromJson(json);

  Map<String, dynamic> toJson() => _$PolicyToJson(this);

  @override
  // TODO: implement hashCode
  int get hashCode => comboPremiumId.hashCode;
}
