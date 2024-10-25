// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deviation_for_cash_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviationForCashRequest _$DeviationForCashRequestFromJson(
        Map<String, dynamic> json) =>
    DeviationForCashRequest(
      applicationId: json['applicationId'] as String,
      customerId: json['customerId'] as String,
      typeOfDeviation: json['typeOfDeviation'] as String,
      approvingAuthorityLevel: json['approvingAuthorityLevel'] as String,
          isDeviation: json['isDeviation'] as bool,
      remarks: json['remarks'] as String? ?? '',
    );

Map<String, dynamic> _$DeviationForCashRequestToJson(
        DeviationForCashRequest instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'customerId': instance.customerId,
      'typeOfDeviation': instance.typeOfDeviation,
      'approvingAuthorityLevel': instance.approvingAuthorityLevel,
      'isDeviation': instance.isDeviation,
      'remarks': instance.remarks,
    };
