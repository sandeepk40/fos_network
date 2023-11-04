// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repayment_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RepaymentResp _$RepaymentRespFromJson(Map<String, dynamic> json) =>
    RepaymentResp(
      status: json['status'] as String,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : RepaymentTableData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RepaymentRespToJson(RepaymentResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

RepaymentTableData _$RepaymentTableDataFromJson(Map<String, dynamic> json) =>
    RepaymentTableData(
      totalAmount: (json['totalAmount'] as num).toDouble(),
      repaymentData: (json['repaymentData'] as List<dynamic>)
          .map((e) => RepaymentData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RepaymentTableDataToJson(RepaymentTableData instance) =>
    <String, dynamic>{
      'totalAmount': instance.totalAmount,
      'repaymentData': instance.repaymentData,
    };

RepaymentData _$RepaymentDataFromJson(Map<String, dynamic> json) =>
    RepaymentData(
      instalmentNo: json['instalmentNo'] as String,
      instalmentDate: json['instalmentDate'] as String,
      instalmentAmount: (json['instalmentAmount'] as num).toDouble(),
    );

Map<String, dynamic> _$RepaymentDataToJson(RepaymentData instance) =>
    <String, dynamic>{
      'instalmentNo': instance.instalmentNo,
      'instalmentDate': instance.instalmentDate,
      'instalmentAmount': instance.instalmentAmount,
    };
