// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_bank_details_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetBankDetailsRes _$ResetBankDetailsResFromJson(Map<String, dynamic> json) =>
    ResetBankDetailsRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResetBankDetailsResToJson(
        ResetBankDetailsRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
