// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aml_match_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AmlMatchResponse _$AmlMatchResponseFromJson(Map<String, dynamic> json) =>
    AmlMatchResponse(
      status: json['status'] as String,
      amlResultData:
          AmlResultData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AmlMatchResponseToJson(AmlMatchResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.amlResultData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AmlResultData _$AmlResultDataFromJson(Map<String, dynamic> json) =>
    AmlResultData(
      amlResults: (json['amlResult'] as List<dynamic>)
          .map((e) => AmlResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AmlResultDataToJson(AmlResultData instance) =>
    <String, dynamic>{
      'amlResult': instance.amlResults,
    };

AmlResult _$AmlResultFromJson(Map<String, dynamic> json) => AmlResult(
      customerId: json['customerId'] as String?,
      customerType: json['customerType'] as String?,
      match: json['match'] as bool?,
    );

Map<String, dynamic> _$AmlResultToJson(AmlResult instance) => <String, dynamic>{
      'customerId': instance.customerId,
      'customerType': instance.customerType,
      'match': instance.match,
    };
