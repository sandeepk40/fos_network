// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'existing_customer_check_save_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExistingCustomerCheckSaveResp _$ExistingCustomerCheckSaveRespFromJson(
        Map<String, dynamic> json) =>
    ExistingCustomerCheckSaveResp(
      status: json['status'] as String,
      data: json['data'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExistingCustomerCheckSaveRespToJson(
        ExistingCustomerCheckSaveResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };
