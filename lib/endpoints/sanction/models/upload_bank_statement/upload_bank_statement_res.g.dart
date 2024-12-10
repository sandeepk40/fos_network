// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_bank_statement_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadBankStatementRes _$UploadBankStatementResFromJson(
        Map<String, dynamic> json) =>
    UploadBankStatementRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UploadBankStatementResToJson(
        UploadBankStatementRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
