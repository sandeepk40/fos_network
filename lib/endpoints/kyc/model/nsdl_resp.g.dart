// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nsdl_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NsdlResp _$NsdlRespFromJson(Map<String, dynamic> json) => NsdlResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : NsdlData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NsdlRespToJson(NsdlResp instance) => <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

NsdlData _$NsdlDataFromJson(Map<String, dynamic> json) => NsdlData(
      panVerifyStatus: json['panVerifyStatus'] as String?,
      fullName: json['fullName'] as String?,
      dob: json['dob'] as String?,
      nameMatchStrength: json['strength'] as String?,
      key: json['key'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$NsdlDataToJson(NsdlData instance) => <String, dynamic>{
      'panVerifyStatus': instance.panVerifyStatus,
      'fullName': instance.fullName,
      'dob': instance.dob,
      'strength': instance.nameMatchStrength,
      'key': instance.key,
      'message': instance.message,
    };
