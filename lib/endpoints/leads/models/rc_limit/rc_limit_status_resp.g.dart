// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rc_limit_status_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RCLimitStatusResponse _$RCLimitStatusResponseFromJson(
        Map<String, dynamic> json) =>
    RCLimitStatusResponse(
      status: json['status'] as String,
      rcLimitData: json['data'] == null
          ? null
          : RCLimitData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RCLimitStatusResponseToJson(
        RCLimitStatusResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.rcLimitData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

RCLimitData _$RCLimitDataFromJson(Map<String, dynamic> json) => RCLimitData(
      dealerCode: json['dealerCode'] as String?,
      dealerEndDate: json['dealerEndDate'] as String?,
      limitAmount: json['amount'] as String?,
      limitCount: json['count'] as String?,
      limitDays: json['agingDays'] as String?,
      noOfBusiDone: json['noOfBusiDone'] as String?,
      utilisationAmount: json['rcAmtPending'] as String?,
      utilisationCount: json['rcPending'] as String?,
      utilisationDays: json['maxAllowableLmtDys'] as String?,
      rcUpdated: json['rcUpdated'] as String?,
    );

Map<String, dynamic> _$RCLimitDataToJson(RCLimitData instance) =>
    <String, dynamic>{
      'amount': instance.limitAmount,
      'count': instance.limitCount,
      'agingDays': instance.limitDays,
      'rcPending': instance.utilisationCount,
      'rcAmtPending': instance.utilisationAmount,
      'maxAllowableLmtDys': instance.utilisationDays,
      'dealerCode': instance.dealerCode,
      'dealerEndDate': instance.dealerEndDate,
      'noOfBusiDone': instance.noOfBusiDone,
      'rcUpdated': instance.rcUpdated,
    };
