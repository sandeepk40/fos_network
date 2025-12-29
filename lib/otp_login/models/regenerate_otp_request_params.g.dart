// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'regenerate_otp_request_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegenerateOtpRequestParams _$RegenerateOtpRequestParamsFromJson(
        Map<String, dynamic> json) =>
    RegenerateOtpRequestParams(
      deviceId: json['deviceId'] as String?,
      mobileNumber: json['mobileLast4'] as String?,
      ipaddress: json['ipaddress'] as String?,
      clientId: json['client_id'] as String?,
      codeVerifier: json['code_verifier'] as String?,
    );

Map<String, dynamic> _$RegenerateOtpRequestParamsToJson(
        RegenerateOtpRequestParams instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'mobileLast4': instance.mobileNumber,
      'ipaddress': instance.ipaddress,
      'code_verifier': instance.codeVerifier,
      'client_id': instance.clientId,
    };
