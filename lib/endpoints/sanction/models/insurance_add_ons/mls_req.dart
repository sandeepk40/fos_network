import "package:json_annotation/json_annotation.dart";

part "mls_req.g.dart";

@JsonSerializable()
class MlsReq {
  @JsonKey(name: "mls")
  late Mls? mls;
  late Mas? mas;

  MlsReq({required this.mls, required this.mas});

  factory MlsReq.fromJson(Map<String, dynamic> json) => _$MlsReqFromJson(json);

  Map<String, dynamic> toJson() => _$MlsReqToJson(this);
}

@JsonSerializable()
class Mls {
  @JsonKey(name: "nominee")
  late Nominee nominee;

  @JsonKey(name: "addInsuranceToLoan")
  late bool addInsuranceToLoan;

  Mls({required this.nominee, required this.addInsuranceToLoan});

  factory Mls.fromJson(Map<String, dynamic> json) => _$MlsFromJson(json);

  Map<String, dynamic> toJson() => _$MlsToJson(this);
}

@JsonSerializable()
class Mas {
  @JsonKey(name: "policy")
  late Policy policy;

  @JsonKey(name: "insured")
  late Insured insured;

  @JsonKey(name: "nominee")
  late Nominee nominee;

  @JsonKey(name: "addInsuranceToLoan")
  late bool addInsuranceToLoan;

  Mas(
      {required this.policy,
      required this.insured,
      required this.nominee,
      required this.addInsuranceToLoan});

  factory Mas.fromJson(Map<String, dynamic> json) => _$MasFromJson(json);

  Map<String, dynamic> toJson() => _$MasToJson(this);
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

  factory Nominee.fromJson(Map<String, dynamic> json) =>
      _$NomineeFromJson(json);

  Map<String, dynamic> toJson() => _$NomineeToJson(this);
}

@JsonSerializable()
class Insured {
  @JsonKey(name: "insuredList")
  late List<MasInsured> insuredList;

  Insured({required this.insuredList});

  factory Insured.fromJson(Map<String, dynamic> json) =>
      _$InsuredFromJson(json);

  Map<String, dynamic> toJson() => _$InsuredToJson(this);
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

  factory MasInsured.fromJson(Map<String, dynamic> json) =>
      _$MasInsuredFromJson(json);

  Map<String, dynamic> toJson() => _$MasInsuredToJson(this);
}

@JsonSerializable()
class Policy {
  @JsonKey(name: "comboPremiumId")
  late String comboPremiumId;

  Policy({required this.comboPremiumId});

  factory Policy.fromJson(Map<String, dynamic> json) => _$PolicyFromJson(json);

  Map<String, dynamic> toJson() => _$PolicyToJson(this);
}
