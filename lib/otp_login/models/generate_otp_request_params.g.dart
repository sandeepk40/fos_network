// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_otp_request_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateOtpRequestParams _$GenerateOtpRequestParamsFromJson(
        Map<String, dynamic> json) =>
    GenerateOtpRequestParams(
      deviceId: json['deviceId'] as String?,
      mobileNumber: json['mobileLast4'] as String?,
      ipaddress: json['ipaddress'] as String?,
      clientId: json['client_id'] as String?,
      codeChallenge: json['code_challenge'] as String?,
      codeChallengeMethod: json['code_challenge_method'] as String?,
    );

Map<String, dynamic> _$GenerateOtpRequestParamsToJson(
        GenerateOtpRequestParams instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'mobileLast4': instance.mobileNumber,
      'ipaddress': instance.ipaddress,
      'code_challenge': instance.codeChallenge,
      'code_challenge_method': instance.codeChallengeMethod,
      'client_id': instance.clientId,
    };
