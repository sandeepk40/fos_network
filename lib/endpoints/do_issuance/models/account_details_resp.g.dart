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
      accountType: json['accountType'] as String?,
      accountHolderName: json['accountHolderName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      bankName: json['bankName'] as String?,
      branch: json['branch'] as String?,
      ifscCode: json['ifscCode'] as String?,
    );

Map<String, dynamic> _$AccountDetailsDataToJson(AccountDetailsData instance) =>
    <String, dynamic>{
      'ifscCode': instance.ifscCode,
      'bankName': instance.bankName,
      'branch': instance.branch,
      'accountNumber': instance.accountNumber,
      'accountHolderName': instance.accountHolderName,
      'accountType': instance.accountType,
    };
