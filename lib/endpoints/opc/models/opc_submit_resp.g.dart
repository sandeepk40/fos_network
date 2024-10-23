// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'opc_submit_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OPCSubmitResp _$OPCSubmitRespFromJson(Map<String, dynamic> json) =>
    OPCSubmitResp(
      status: json['status'] as String,
      data: json['data'] as String? ?? "",
    );

Map<String, dynamic> _$OPCSubmitRespToJson(OPCSubmitResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };
