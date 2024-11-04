// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pan_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PANReportResp _$PANReportRespFromJson(Map<String, dynamic> json) =>
    PANReportResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : PANReportData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PANReportRespToJson(PANReportResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

PANReportData _$PANReportDataFromJson(Map<String, dynamic> json) =>
    PANReportData(
      panNumber: json['panNumber'] as String?,
      panStatus: json['panStatus'] as String?,
      nameMatchingStatus: json['nameMatchingStatus'] as String?,
      dobMatchingStatus: json['dobMatchingStatus'] as String?,
      aadhaarSeedingStatus: json['aadhaarSeedingStatus'] as String?,
      panNameEntered: json['panNameEntered'] as String?,
      panDobEntered: json['panDobEntered'] as String?,
      panRemarks: json['panRemarks'] as String?,
      nameMatchPercentage: json['nameMatchPercentage'] as String?,
    );

Map<String, dynamic> _$PANReportDataToJson(PANReportData instance) =>
    <String, dynamic>{
      'panNumber': instance.panNumber,
      'panStatus': instance.panStatus,
      'nameMatchingStatus': instance.nameMatchingStatus,
      'dobMatchingStatus': instance.dobMatchingStatus,
      'aadhaarSeedingStatus': instance.aadhaarSeedingStatus,
      'panNameEntered': instance.panNameEntered,
      'panDobEntered': instance.panDobEntered,
      'panRemarks': instance.panRemarks,
      'nameMatchPercentage': instance.nameMatchPercentage,
    };
