// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kebab_enable_disable_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse _$ApiResponseFromJson(Map<String, dynamic> json) => ApiResponse(
      status: json['status'] as String,
      data:
          KebabEnableDisableResp.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ApiResponseToJson(ApiResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

KebabEnableDisableResp _$KebabEnableDisableRespFromJson(
        Map<String, dynamic> json) =>
    KebabEnableDisableResp(
      verticalCode: json['verticalCode'] as String,
      contractType: json['contractType'] as String,
      stage: json['stage'] as String,
      kebabMenuDisplay: (json['kebabMenuDisplay'] as List<dynamic>?)
          ?.map((e) => KebabMenuDisplay.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$KebabEnableDisableRespToJson(
        KebabEnableDisableResp instance) =>
    <String, dynamic>{
      'verticalCode': instance.verticalCode,
      'contractType': instance.contractType,
      'stage': instance.stage,
      'kebabMenuDisplay': instance.kebabMenuDisplay,
    };

KebabMenuDisplay _$KebabMenuDisplayFromJson(Map<String, dynamic> json) =>
    KebabMenuDisplay(
      name: json['name'] as String,
      enabled: json['enabled'] as String,
      isVisible: json['isVisible'] as String,
    );

Map<String, dynamic> _$KebabMenuDisplayToJson(KebabMenuDisplay instance) =>
    <String, dynamic>{
      'name': instance.name,
      'enabled': instance.enabled,
      'isVisible': instance.isVisible,
    };
