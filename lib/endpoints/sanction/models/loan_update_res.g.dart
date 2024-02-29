// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_update_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoanUpdateRes _$LoanUpdateResFromJson(Map<String, dynamic> json) =>
    LoanUpdateRes(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanUpdateResToJson(LoanUpdateRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
    };
