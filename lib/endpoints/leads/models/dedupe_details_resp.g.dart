// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dedupe_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DedupeDetailsResp _$DedupeDetailsRespFromJson(Map<String, dynamic> json) =>
    DedupeDetailsResp(
      data: json['data'] == null
          ? null
          : DataResponse.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDetailsRespToJson(DedupeDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

DataResponse _$DataResponseFromJson(Map<String, dynamic> json) => DataResponse(
      result: json['result'] == null
          ? null
          : DataResult.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DataResponseToJson(DataResponse instance) =>
    <String, dynamic>{
      'result': instance.result,
    };

DataResult _$DataResultFromJson(Map<String, dynamic> json) => DataResult(
      value: json['value'],
    );

Map<String, dynamic> _$DataResultToJson(DataResult instance) =>
    <String, dynamic>{
      'value': instance.value,
    };

CustomerDetails _$CustomerDetailsFromJson(Map<String, dynamic> json) =>
    CustomerDetails(
      entityName: json['entityName'] as String?,
      entityType: json['entityType'] as String?,
      fathersName: json['fathersName'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      customerId: json['customerId'] as String?,
      clusterId: json['clusterId'] as String?,
      dedupeType: json['dedupeType'] as String?,
      matchType: json['matchType'] as String?,
      delinquencyFlag: json['delinquencyFlag'] as bool?,
    );

Map<String, dynamic> _$CustomerDetailsToJson(CustomerDetails instance) =>
    <String, dynamic>{
      'entityName': instance.entityName,
      'entityType': instance.entityType,
      'fathersName': instance.fathersName,
      'mobileNumber': instance.mobileNumber,
      'customerId': instance.customerId,
      'clusterId': instance.clusterId,
      'dedupeType': instance.dedupeType,
      'matchType': instance.matchType,
      'delinquencyFlag': instance.delinquencyFlag,
    };
