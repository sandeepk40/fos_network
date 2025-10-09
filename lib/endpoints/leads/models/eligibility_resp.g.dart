// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'eligibility_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EligibilityResponse _$EligibilityResponseFromJson(Map<String, dynamic> json) =>
    EligibilityResponse(
      status: json['status'] as String,
      data: EligibilityData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EligibilityResponseToJson(
        EligibilityResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

EligibilityData _$EligibilityDataFromJson(Map<String, dynamic> json) =>
    EligibilityData(
      apiName: json['apiName'] as String,
      data: json['data'] as String,
    );

Map<String, dynamic> _$EligibilityDataToJson(EligibilityData instance) =>
    <String, dynamic>{
      'apiName': instance.apiName,
      'data': instance.data,
    };
