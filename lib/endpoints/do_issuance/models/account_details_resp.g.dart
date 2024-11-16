// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountDetailsResp _$AccountDetailsRespFromJson(Map<String, dynamic> json) =>
    AccountDetailsResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      accountDetails: json['data'] == null
          ? null
          : AccountDetailsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountDetailsRespToJson(AccountDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.accountDetails,
    };

AccountDetailsData _$AccountDetailsDataFromJson(Map<String, dynamic> json) =>
    AccountDetailsData(
      applicationId: json['applicationId'] as String,
      leadId: json['leadId'] as String,
      customerUUID: json['customerUUID'] as String,
    );

Map<String, dynamic> _$AccountDetailsDataToJson(AccountDetailsData instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'leadId': instance.leadId,
      'customerUUID': instance.customerUUID,
    };
