// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calculate_premium_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CalculatePremiumReq _$CalculatePremiumReqFromJson(Map<String, dynamic> json) =>
    CalculatePremiumReq(
      policy: json['policy'] == null
          ? null
          : CalculatePremiumPolicy.fromJson(
              json['policy'] as Map<String, dynamic>),
      insured: (json['insured'] as List<dynamic>?)
          ?.map((e) =>
              CalculatePremiumMasInsured.fromJson(e as Map<String, dynamic>))
          .toList(),
      masNominee: json['masNominee'] == null
          ? null
          : CalculatePremiumNominee.fromJson(
              json['masNominee'] as Map<String, dynamic>),
      mlsNominee: json['mlsNominee'] == null
          ? null
          : CalculatePremiumNominee.fromJson(
              json['mlsNominee'] as Map<String, dynamic>),
      tenure: (json['tenure'] as num).toInt(),
      financeAmount: (json['financeAmount'] as num).toDouble(),
      applicantType: json['applicantType'] as String?,
    );

Map<String, dynamic> _$CalculatePremiumReqToJson(
        CalculatePremiumReq instance) =>
    <String, dynamic>{
      'tenure': instance.tenure,
      'financeAmount': instance.financeAmount,
      'policy': instance.policy,
      'insured': instance.insured,
      'masNominee': instance.masNominee,
      'mlsNominee': instance.mlsNominee,
      'applicantType': instance.applicantType,
    };

CalculatePremiumNominee _$CalculatePremiumNomineeFromJson(
        Map<String, dynamic> json) =>
    CalculatePremiumNominee(
      name: json['name'] as String,
      gender: json['gender'] as String,
      relationWithApplicant: json['relationWithApplicant'] as String,
      dob: json['dob'] as String,
    );

Map<String, dynamic> _$CalculatePremiumNomineeToJson(
        CalculatePremiumNominee instance) =>
    <String, dynamic>{
      'name': instance.name,
      'gender': instance.gender,
      'relationWithApplicant': instance.relationWithApplicant,
      'dob': instance.dob,
    };

CalculatePremiumMasInsured _$CalculatePremiumMasInsuredFromJson(
        Map<String, dynamic> json) =>
    CalculatePremiumMasInsured(
      insuredName: json['insuredName'] as String,
      insuredGender: json['insuredGender'] as String,
      relationWithApplicant: json['relationWithApplicant'] as String,
      dob: json['dob'] as String,
      insuredType: json['insuredType'] as String,
    );

Map<String, dynamic> _$CalculatePremiumMasInsuredToJson(
        CalculatePremiumMasInsured instance) =>
    <String, dynamic>{
      'insuredName': instance.insuredName,
      'insuredGender': instance.insuredGender,
      'relationWithApplicant': instance.relationWithApplicant,
      'dob': instance.dob,
      'insuredType': instance.insuredType,
    };

CalculatePremiumPolicy _$CalculatePremiumPolicyFromJson(
        Map<String, dynamic> json) =>
    CalculatePremiumPolicy(
      comboPremiumId: json['comboPremiumId'] as String,
    );

Map<String, dynamic> _$CalculatePremiumPolicyToJson(
        CalculatePremiumPolicy instance) =>
    <String, dynamic>{
      'comboPremiumId': instance.comboPremiumId,
    };
