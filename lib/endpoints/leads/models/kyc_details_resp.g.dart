// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KYCDetailsResp _$KYCDetailsRespFromJson(Map<String, dynamic> json) =>
    KYCDetailsResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : KYCReportData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KYCDetailsRespToJson(KYCDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

KYCReportData _$KYCReportDataFromJson(Map<String, dynamic> json) =>
    KYCReportData(
      firstName: json['firstName'] as String,
      middleName: json['middleName'] as String,
      lastName: json['lastName'] as String,
      dob: json['dob'] as String,
      gender: json['gender'] as String,
      address: json['address'] as String,
      pincode: json['pinCode'] as String,
      poiTitle: json['poiTitle'] as String,
      poiNumber: json['poiNumber'] as String,
      ids: (json['ids'] as List<dynamic>)
          .map((e) => KYCReportID.fromJson(e as Map<String, dynamic>))
          .toList(),
      photo: json['photo'] as String?,
    );

Map<String, dynamic> _$KYCReportDataToJson(KYCReportData instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'dob': instance.dob,
      'gender': instance.gender,
      'address': instance.address,
      'pinCode': instance.pincode,
      'poiTitle': instance.poiTitle,
      'poiNumber': instance.poiNumber,
      'ids': instance.ids,
      'photo': instance.photo,
    };

KYCReportID _$KYCReportIDFromJson(Map<String, dynamic> json) => KYCReportID(
      title: json['title'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$KYCReportIDToJson(KYCReportID instance) =>
    <String, dynamic>{
      'title': instance.title,
      'value': instance.value,
    };
