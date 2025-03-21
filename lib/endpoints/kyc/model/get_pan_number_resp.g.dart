// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_pan_number_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPanNumberResp _$GetPanNumberRespFromJson(Map<String, dynamic> json) =>
    GetPanNumberResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: GetPanData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetPanNumberRespToJson(GetPanNumberResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

GetPanData _$GetPanDataFromJson(Map<String, dynamic> json) => GetPanData(
      panNumber: json['panNumber'] as String,
      panNameEntered: json['panNameEntered'] as String,
      panDobEntered: json['panDobEntered'] as String,
      aadhaarSeedingStatus: json['aadhaarSeedingStatus'] as String,
      panRemarks: json['panRemarks'] as String,
      panStatus: json['panStatus'] as String,
      dobMatchingStatus: json['dobMatchingStatus'] as String,
      nameMatchingStatus: json['nameMatchingStatus'] as String,
      nameMatchPercentage: json['nameMatchPercentage'] as String,
    );

Map<String, dynamic> _$GetPanDataToJson(GetPanData instance) =>
    <String, dynamic>{
      'panNumber': instance.panNumber,
      'panNameEntered': instance.panNameEntered,
      'panDobEntered': instance.panDobEntered,
      'aadhaarSeedingStatus': instance.aadhaarSeedingStatus,
      'panRemarks': instance.panRemarks,
      'panStatus': instance.panStatus,
      'dobMatchingStatus': instance.dobMatchingStatus,
      'nameMatchingStatus': instance.nameMatchingStatus,
      'nameMatchPercentage': instance.nameMatchPercentage,
    };
