// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpv_wavier_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CpvWavierResponse _$CpvWavierResponseFromJson(Map<String, dynamic> json) =>
    CpvWavierResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : ResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CpvWavierResponseToJson(CpvWavierResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

ResponseData _$ResponseDataFromJson(Map<String, dynamic> json) => ResponseData(
      cpvFiIndicator: json['cpvFiIndicator'] as String?,
      cpvWavier: json['cpvWavier'] as bool?,
    );

Map<String, dynamic> _$ResponseDataToJson(ResponseData instance) =>
    <String, dynamic>{
      'cpvFiIndicator': instance.cpvFiIndicator,
      'cpvWavier': instance.cpvWavier,
    };
