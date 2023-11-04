// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_customer_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteCustomerResp _$DeleteCustomerRespFromJson(Map<String, dynamic> json) =>
    DeleteCustomerResp(
      status: json['status'] as String,
      data: json['data'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeleteCustomerRespToJson(DeleteCustomerResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
