// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'residential_detail_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResidentialDetailResp _$ResidentialDetailRespFromJson(
        Map<String, dynamic> json) =>
    ResidentialDetailResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: ResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResidentialDetailRespToJson(
        ResidentialDetailResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

ResponseData _$ResponseDataFromJson(Map<String, dynamic> json) => ResponseData(
      residenceType: json['residenceType'] as String?,
      residenceStability: json['residenceStability'] as bool?,
    );

Map<String, dynamic> _$ResponseDataToJson(ResponseData instance) =>
    <String, dynamic>{
      'residenceType': instance.residenceType,
      'residenceStability': instance.residenceStability,
    };
