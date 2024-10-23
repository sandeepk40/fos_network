// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpc_remarks_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CPCRemarksResp _$CPCRemarksRespFromJson(Map<String, dynamic> json) =>
    CPCRemarksResp(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : CPCResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CPCRemarksRespToJson(CPCRemarksResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

CPCResponseData _$CPCResponseDataFromJson(Map<String, dynamic> json) =>
    CPCResponseData(
      cpcRemarks: (json['cpcRemarks'] as List<dynamic>)
          .map((e) => CPCRemarks.fromJson(e as Map<String, dynamic>))
          .toList(),
      date: json['date'] as String,
    );

Map<String, dynamic> _$CPCResponseDataToJson(CPCResponseData instance) =>
    <String, dynamic>{
      'cpcRemarks': instance.cpcRemarks,
      'date': instance.date,
    };

CPCRemarks _$CPCRemarksFromJson(Map<String, dynamic> json) => CPCRemarks(
      postSanction: (json['postSanction'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String?).toList()),
      ),
      dedupe:
          (json['dedupe'] as List<dynamic>).map((e) => e as String).toList(),
      customerId: json['customerId'] as String,
      count: (json['count'] as num?)?.toInt(),
      customerType: json['customerType'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      middleName: json['middleName'] as String?,
    );

Map<String, dynamic> _$CPCRemarksToJson(CPCRemarks instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'customerType': instance.customerType,
      'count': instance.count,
      'postSanction': instance.postSanction,
      'dedupe': instance.dedupe,
    };

UWCommentsResp _$UWCommentsRespFromJson(Map<String, dynamic> json) =>
    UWCommentsResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : UWCommentsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UWCommentsRespToJson(UWCommentsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

UWCommentsData _$UWCommentsDataFromJson(Map<String, dynamic> json) =>
    UWCommentsData(
      underwriterComments: (json['underwriterComments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$UWCommentsDataToJson(UWCommentsData instance) =>
    <String, dynamic>{
      'underwriterComments': instance.underwriterComments,
    };
