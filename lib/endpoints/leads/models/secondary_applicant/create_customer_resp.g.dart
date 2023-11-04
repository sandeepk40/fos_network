// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_customer_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCustomerResp _$CreateCustomerRespFromJson(Map<String, dynamic> json) =>
    CreateCustomerResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateCustomerRespToJson(CreateCustomerResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
