// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationResp _$NotificationRespFromJson(Map<String, dynamic> json) =>
    NotificationResp(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationRespToJson(NotificationResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      userId: json['userId'] as String?,
      notificationId: json['notificationId'] as String?,
      leadId: json['leadId'] as String?,
      applicantId: json['applicantId'] as String?,
      applicationId: json['applicationId'] as String?,
      customerType: json['customerType'] as String?,
      notificationMessage: json['notificationMessage'] as String?,
      notificationTitle: json['notificationTitle'] as String?,
      callBackType: json['callBackType'] as String?,
      cpcName: json['cpcName'] as String?,
      cpcCode: json['cpcCode'] as String?,
      customerName: json['customerName'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      isRead: json['isRead'] as bool?,
      isActionAble: json['isActionAble'] as bool?,
      timeElapsed: json['timeElapsed'] as String?,
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'notificationId': instance.notificationId,
      'leadId': instance.leadId,
      'applicantId': instance.applicantId,
      'applicationId': instance.applicationId,
      'customerType': instance.customerType,
      'notificationMessage': instance.notificationMessage,
      'notificationTitle': instance.notificationTitle,
      'callBackType': instance.callBackType,
      'cpcName': instance.cpcName,
      'cpcCode': instance.cpcCode,
      'customerName': instance.customerName,
      'createdAt': instance.createdAt?.toIso8601String(),
      'isRead': instance.isRead,
      'isActionAble': instance.isActionAble,
      'timeElapsed': instance.timeElapsed,
    };
