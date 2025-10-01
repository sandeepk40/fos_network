// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pcl_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PCLResp _$PCLRespFromJson(Map<String, dynamic> json) => PCLResp(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ClosureResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PCLRespToJson(PCLResp instance) => <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

ClosureResponse _$ClosureResponseFromJson(Map<String, dynamic> json) =>
    ClosureResponse(
      responseMessage: json['responseMessage'] as String?,
      accountType: json['accountType'] as String,
      closureAmount: json['closureAmount'] as String,
      chargeTypes: (json['chargeTypes'] as List<dynamic>)
          .map((e) => ChargeType.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ClosureResponseToJson(ClosureResponse instance) =>
    <String, dynamic>{
      'responseMessage': instance.responseMessage,
      'accountType': instance.accountType,
      'closureAmount': instance.closureAmount,
      'chargeTypes': instance.chargeTypes,
    };

ChargeType _$ChargeTypeFromJson(Map<String, dynamic> json) => ChargeType(
      chargeDescription: json['chargeDescription'] as String,
      chargeAmount: json['chargeAmount'] as String,
    );

Map<String, dynamic> _$ChargeTypeToJson(ChargeType instance) =>
    <String, dynamic>{
      'chargeDescription': instance.chargeDescription,
      'chargeAmount': instance.chargeAmount,
    };
