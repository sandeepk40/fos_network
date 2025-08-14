// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoanStatusResponse _$LoanStatusResponseFromJson(Map<String, dynamic> json) =>
    LoanStatusResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : LoanStatusResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanStatusResponseToJson(LoanStatusResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

LoanStatusResponseData _$LoanStatusResponseDataFromJson(
        Map<String, dynamic> json) =>
    LoanStatusResponseData(
      applicationStatus: json['applicationStatus'] as String,
      applicationStage: json['applicationStage'] as String?,
      customerStatus: (json['customerStatusResponse'] as List<dynamic>)
          .map((e) => CustomerStatus.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LoanStatusResponseDataToJson(
        LoanStatusResponseData instance) =>
    <String, dynamic>{
      'applicationStatus': instance.applicationStatus,
      'applicationStage': instance.applicationStage,
      'customerStatusResponse': instance.customerStatus,
    };

CustomerStatus _$CustomerStatusFromJson(Map<String, dynamic> json) =>
    CustomerStatus(
      customerId: json['customerId'] as String,
      customerStatus: json['customerStatus'] as String,
    );

Map<String, dynamic> _$CustomerStatusToJson(CustomerStatus instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'customerStatus': instance.customerStatus,
    };
