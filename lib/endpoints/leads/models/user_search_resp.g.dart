// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSearchResp _$UserSearchRespFromJson(Map<String, dynamic> json) =>
    UserSearchResp(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserSearchRespToJson(UserSearchResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      sapCode: json['sapCode'] as String?,
      name: json['name'] as String?,
      mobileNo: json['mobileNo'] as String?,
      verticalCode: json['verticalCode'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'sapCode': instance.sapCode,
      'name': instance.name,
      'mobileNo': instance.mobileNo,
      'verticalCode': instance.verticalCode,
    };
