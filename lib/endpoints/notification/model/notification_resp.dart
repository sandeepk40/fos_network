import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "notification_resp.g.dart";

@JsonSerializable()
class NotificationResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  List<NotificationData>? data;

  NotificationResp({
    required this.status,
    this.data,
    this.errorResponse,
  });

  factory NotificationResp.fromJson(Map<String, dynamic> json) =>
      _$NotificationRespFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationRespToJson(this);
}

@JsonSerializable()
class NotificationData {
  @JsonKey(name: "userId")
  final String userId;
  @JsonKey(name: "notificationId")
  final String notificationId;
  @JsonKey(name: "leadId")
  final String leadId;
  @JsonKey(name: "applicantId")
  final String applicantId;
  @JsonKey(name: "applicationId")
  final String applicationId;
  @JsonKey(name: "customerType")
  final String customerType;
  @JsonKey(name: "notificationMessage")
  final String notificationMessage;
  @JsonKey(name: "notificationTitle")
  final String notificationTitle;
  @JsonKey(name: "callBackType")
  final String callBackType;
  @JsonKey(name: "cpcName")
  final dynamic cpcName;
  @JsonKey(name: "cpcCode")
  final dynamic cpcCode;
  @JsonKey(name: "customerName")
  final String customerName;
  @JsonKey(name: "createdAt")
  final DateTime createdAt;
  @JsonKey(name: "isRead")
  final bool isRead;
  @JsonKey(name: "isActionAble")
  final bool isActionAble;
  @JsonKey(name: "timeElapsed")
  final String timeElapsed;

  NotificationData({
    required this.userId,
    required this.notificationId,
    required this.leadId,
    required this.applicantId,
    required this.applicationId,
    required this.customerType,
    required this.notificationMessage,
    required this.notificationTitle,
    required this.callBackType,
    required this.cpcName,
    required this.cpcCode,
    required this.customerName,
    required this.createdAt,
    required this.isRead,
    required this.isActionAble,
    required this.timeElapsed,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}
