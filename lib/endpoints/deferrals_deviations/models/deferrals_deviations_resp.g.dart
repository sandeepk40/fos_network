// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deferrals_deviations_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeferralsDeviationsResp _$DeferralsDeviationsRespFromJson(
        Map<String, dynamic> json) =>
    DeferralsDeviationsResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : DeferralsDeviationsData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeferralsDeviationsRespToJson(
        DeferralsDeviationsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

DeferralsDeviationsData _$DeferralsDeviationsDataFromJson(
        Map<String, dynamic> json) =>
    DeferralsDeviationsData(
      personas: (json['personas'] as List<dynamic>?)
          ?.map((e) => Personas.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DeferralsDeviationsDataToJson(
        DeferralsDeviationsData instance) =>
    <String, dynamic>{
      'personas': instance.personas,
    };

Personas _$PersonasFromJson(Map<String, dynamic> json) => Personas(
      persona: json['persona'] as String?,
      name: json['name'] as String?,
      deviations: (json['deviations'] as List<dynamic>?)
          ?.map((e) => DeviationsDeferredDocumentsDetails.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      deferrals: (json['deferrals'] as List<dynamic>?)
          ?.map((e) => DeviationsDeferredDocumentsDetails.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PersonasToJson(Personas instance) => <String, dynamic>{
      'persona': instance.persona,
      'name': instance.name,
      'deviations': instance.deviations,
      'deferrals': instance.deferrals,
    };

DeviationsDeferredDocumentsDetails _$DeviationsDeferredDocumentsDetailsFromJson(
        Map<String, dynamic> json) =>
    DeviationsDeferredDocumentsDetails(
      deferralTillDate: json['deferralTillDate'] as String?,
      description: json['description'] as String?,
      approval: json['approval'] as String?,
      deviationCode: json['deviationCode'] as String?,
      docName: json['docName'] as String?,
    );

Map<String, dynamic> _$DeviationsDeferredDocumentsDetailsToJson(
        DeviationsDeferredDocumentsDetails instance) =>
    <String, dynamic>{
      'deferralTillDate': instance.deferralTillDate,
      'description': instance.description,
      'approval': instance.approval,
      'deviationCode': instance.deviationCode,
      'docName': instance.docName,
    };
