// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total_exposure_cad_limit_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TotalExposureCadLimitResponse _$TotalExposureCadLimitResponseFromJson(
        Map<String, dynamic> json) =>
    TotalExposureCadLimitResponse(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : CadLimitData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TotalExposureCadLimitResponseToJson(
        TotalExposureCadLimitResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

CadLimitData _$CadLimitDataFromJson(Map<String, dynamic> json) => CadLimitData(
      approvingAuthorityLevel: json['approvingAuthorityLevel'] as String?,
      cadLimitDataList: (json['cadLimitDataList'] as List<dynamic>?)
          ?.map((e) => CadLimitDataList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CadLimitDataToJson(CadLimitData instance) =>
    <String, dynamic>{
      'approvingAuthorityLevel': instance.approvingAuthorityLevel,
      'cadLimitDataList': instance.cadLimitDataList,
    };

CadLimitDataList _$CadLimitDataListFromJson(Map<String, dynamic> json) =>
    CadLimitDataList(
      title: json['title'] as String?,
      value: json['value'] as String?,
    );

Map<String, dynamic> _$CadLimitDataListToJson(CadLimitDataList instance) =>
    <String, dynamic>{
      'title': instance.title,
      'value': instance.value,
    };
