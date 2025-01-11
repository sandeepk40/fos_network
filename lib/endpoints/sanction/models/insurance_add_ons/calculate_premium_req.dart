import "package:flutter/foundation.dart";
import "package:json_annotation/json_annotation.dart";

part "calculate_premium_req.g.dart";

@JsonSerializable()
class CalculatePremiumReq {
  @JsonKey(name: "tenure")
  late int tenure;

  @JsonKey(name: "financeAmount")
  late double financeAmount;

  @JsonKey(name: "policy")
  late CalculatePremiumPolicy? policy;

  @JsonKey(name: "insured")
  late List<CalculatePremiumMasInsured>? insured;

  @JsonKey(name: "masNominee")
  late CalculatePremiumNominee? masNominee;

  @JsonKey(name: "mlsNominee")
  late CalculatePremiumNominee? mlsNominee;

  @JsonKey(name: "applicantType")
  late String? applicantType;

  CalculatePremiumReq({
    required this.policy,
    required this.insured,
    required this.masNominee,
    required this.mlsNominee,
    required this.tenure,
    required this.financeAmount,
    required this.applicantType,
  });

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CalculatePremiumReq &&
            other.masNominee == masNominee &&
            other.mlsNominee == mlsNominee &&
            other.tenure == tenure &&
            other.financeAmount == financeAmount &&
            listEquals(other.insured, insured) &&
            other.policy == policy &&
            other.applicantType == applicantType;
  }

  @override
  String toString() {
    return "{masNominee: {$masNominee}, mlsNominee: {$mlsNominee}, tenure: {$tenure}, financeAmount: {$financeAmount}, insured: $insured, policy: $policy}";
  }

  factory CalculatePremiumReq.fromJson(Map<String, dynamic> json) =>
      _$CalculatePremiumReqFromJson(json);

  Map<String, dynamic> toJson() => _$CalculatePremiumReqToJson(this);

  @override
  // TODO: implement hashCode
  int get hashCode =>
      masNominee.hashCode ^
      mlsNominee.hashCode ^
      tenure.hashCode ^
      financeAmount.hashCode ^
      insured.hashCode ^
      policy.hashCode ^
      applicantType.hashCode;
}

@JsonSerializable()
class CalculatePremiumNominee {
  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "gender")
  late String gender;

  @JsonKey(name: "relationWithApplicant")
  late String relationWithApplicant;

  @JsonKey(name: "dob")
  late String dob;

  CalculatePremiumNominee({
    required this.name,
    required this.gender,
    required this.relationWithApplicant,
    required this.dob,
  });

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CalculatePremiumNominee &&
            other.gender == gender &&
            other.relationWithApplicant == relationWithApplicant &&
            other.name == name &&
            other.dob == dob;
  }

  @override
  String toString() {
    return "name: $name, gender: $gender, dob: $dob, relationWithApplicant: $relationWithApplicant";
  }

  factory CalculatePremiumNominee.fromJson(Map<String, dynamic> json) =>
      _$CalculatePremiumNomineeFromJson(json);

  Map<String, dynamic> toJson() => _$CalculatePremiumNomineeToJson(this);

  @override
  // TODO: implement hashCode
  int get hashCode =>
      name.hashCode ^
      gender.hashCode ^
      dob.hashCode ^
      relationWithApplicant.hashCode;
}

@JsonSerializable()
class CalculatePremiumMasInsured {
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

  CalculatePremiumMasInsured({
    required this.insuredName,
    required this.insuredGender,
    required this.relationWithApplicant,
    required this.dob,
    required this.insuredType,
  });

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CalculatePremiumMasInsured &&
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

  factory CalculatePremiumMasInsured.fromJson(Map<String, dynamic> json) =>
      _$CalculatePremiumMasInsuredFromJson(json);

  Map<String, dynamic> toJson() => _$CalculatePremiumMasInsuredToJson(this);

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
class CalculatePremiumPolicy {
  @JsonKey(name: "comboPremiumId")
  late String comboPremiumId;

  CalculatePremiumPolicy({required this.comboPremiumId});

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CalculatePremiumPolicy &&
            other.comboPremiumId == comboPremiumId;
  }

  @override
  String toString() {
    return "comboPremiumId: $comboPremiumId";
  }

  factory CalculatePremiumPolicy.fromJson(Map<String, dynamic> json) =>
      _$CalculatePremiumPolicyFromJson(json);

  Map<String, dynamic> toJson() => _$CalculatePremiumPolicyToJson(this);

  @override
  // TODO: implement hashCode
  int get hashCode => comboPremiumId.hashCode;
}
