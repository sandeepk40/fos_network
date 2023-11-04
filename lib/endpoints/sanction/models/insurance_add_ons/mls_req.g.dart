// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mls_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MlsReq _$MlsReqFromJson(Map<String, dynamic> json) => MlsReq(
      mls: json['mls'] == null
          ? null
          : Mls.fromJson(json['mls'] as Map<String, dynamic>),
      mas: json['mas'] == null
          ? null
          : Mas.fromJson(json['mas'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MlsReqToJson(MlsReq instance) => <String, dynamic>{
      'mls': instance.mls,
      'mas': instance.mas,
    };

Mls _$MlsFromJson(Map<String, dynamic> json) => Mls(
      nominee: Nominee.fromJson(json['nominee'] as Map<String, dynamic>),
      addInsuranceToLoan: json['addInsuranceToLoan'] as bool,
    );

Map<String, dynamic> _$MlsToJson(Mls instance) => <String, dynamic>{
      'nominee': instance.nominee,
      'addInsuranceToLoan': instance.addInsuranceToLoan,
    };

Mas _$MasFromJson(Map<String, dynamic> json) => Mas(
      policy: Policy.fromJson(json['policy'] as Map<String, dynamic>),
      insured: Insured.fromJson(json['insured'] as Map<String, dynamic>),
      nominee: Nominee.fromJson(json['nominee'] as Map<String, dynamic>),
      addInsuranceToLoan: json['addInsuranceToLoan'] as bool,
    );

Map<String, dynamic> _$MasToJson(Mas instance) => <String, dynamic>{
      'policy': instance.policy,
      'insured': instance.insured,
      'nominee': instance.nominee,
      'addInsuranceToLoan': instance.addInsuranceToLoan,
    };

Nominee _$NomineeFromJson(Map<String, dynamic> json) => Nominee(
      name: json['name'] as String,
      gender: json['gender'] as String,
      relationWithApplicant: json['relationWithApplicant'] as String,
      dob: json['dob'] as String,
    );

Map<String, dynamic> _$NomineeToJson(Nominee instance) => <String, dynamic>{
      'name': instance.name,
      'gender': instance.gender,
      'relationWithApplicant': instance.relationWithApplicant,
      'dob': instance.dob,
    };

Insured _$InsuredFromJson(Map<String, dynamic> json) => Insured(
      insuredList: (json['insuredList'] as List<dynamic>)
          .map((e) => MasInsured.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InsuredToJson(Insured instance) => <String, dynamic>{
      'insuredList': instance.insuredList,
    };

MasInsured _$MasInsuredFromJson(Map<String, dynamic> json) => MasInsured(
      insuredName: json['insuredName'] as String,
      insuredGender: json['insuredGender'] as String,
      relationWithApplicant: json['relationWithApplicant'] as String,
      dob: json['dob'] as String,
      insuredType: json['insuredType'] as String,
    );

Map<String, dynamic> _$MasInsuredToJson(MasInsured instance) =>
    <String, dynamic>{
      'insuredName': instance.insuredName,
      'insuredGender': instance.insuredGender,
      'relationWithApplicant': instance.relationWithApplicant,
      'dob': instance.dob,
      'insuredType': instance.insuredType,
    };

Policy _$PolicyFromJson(Map<String, dynamic> json) => Policy(
      comboPremiumId: json['comboPremiumId'] as String,
    );

Map<String, dynamic> _$PolicyToJson(Policy instance) => <String, dynamic>{
      'comboPremiumId': instance.comboPremiumId,
    };
