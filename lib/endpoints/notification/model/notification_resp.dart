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
  String? userId;
  @JsonKey(name: "notificationId")
  String? notificationId;
  @JsonKey(name: "leadId")
  String? leadId;
  @JsonKey(name: "applicantId")
  String? applicantId;
  @JsonKey(name: "applicationId")
  String? applicationId;
  @JsonKey(name: "customerType")
  String? customerType;
  @JsonKey(name: "notificationMessage")
  String? notificationMessage;
  @JsonKey(name: "notificationTitle")
  String? notificationTitle;
  @JsonKey(name: "callBackType")
  String? callBackType;
  @JsonKey(name: "cpcName")
  String? cpcName;
  @JsonKey(name: "cpcCode")
  String? cpcCode;
  @JsonKey(name: "customerName")
  String? customerName;
  @JsonKey(name: "createdAt")
  DateTime? createdAt;
  @JsonKey(name: "isRead")
  bool? isRead;
  @JsonKey(name: "isActionAble")
  bool? isActionAble;
  @JsonKey(name: "timeElapsed")
  String? timeElapsed;

  NotificationData({
    this.userId,
    this.notificationId,
    this.leadId,
    this.applicantId,
    this.applicationId,
    this.customerType,
    this.notificationMessage,
    this.notificationTitle,
    this.callBackType,
    this.cpcName,
    this.cpcCode,
    this.customerName,
    this.createdAt,
    this.isRead,
    this.isActionAble,
    this.timeElapsed,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}
