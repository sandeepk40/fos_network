// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leads_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeadsResp _$LeadsRespFromJson(Map<String, dynamic> json) => LeadsResp(
      status: json['status'] as String,
      leads: (json['data'] as List<dynamic>)
          .map((e) => LeadInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeadsRespToJson(LeadsResp instance) => <String, dynamic>{
      'status': instance.status,
      'data': instance.leads,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

LeadInfo _$LeadInfoFromJson(Map<String, dynamic> json) => LeadInfo(
      leadId: json['leadId'] as String,
      userId: json['userId'] as String,
      mobileNumber: json['mobileNumber'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      createdAt: json['createdAt'] as int,
      updatedAt: json['updatedAt'] as int,
      customerUUID: json['customerUUID'] as String? ?? "",
      applicantId: json['applicantId'] as String,
      applicationId: json['applicationId'] as String? ?? "",
    );

Map<String, dynamic> _$LeadInfoToJson(LeadInfo instance) => <String, dynamic>{
      'leadId': instance.leadId,
      'userId': instance.userId,
      'mobileNumber': instance.mobileNumber,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'customerUUID': instance.customerUUID,
      'applicationId': instance.applicationId,
      'applicantId': instance.applicantId,
    };
