// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_request_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyOtpRequestParams _$VerifyOtpRequestParamsFromJson(
        Map<String, dynamic> json) =>
    VerifyOtpRequestParams(
      ipaddress: json['ipaddress'] as String?,
      otp: json['otp'] as String?,
      codeVerifier: json['code_verifier'] as String?,
      clientId: json['client_id'] as String?,
    );

Map<String, dynamic> _$VerifyOtpRequestParamsToJson(
        VerifyOtpRequestParams instance) =>
    <String, dynamic>{
      'ipaddress': instance.ipaddress,
      'code_verifier': instance.codeVerifier,
      'otp': instance.otp,
      'client_id': instance.clientId,
    };
