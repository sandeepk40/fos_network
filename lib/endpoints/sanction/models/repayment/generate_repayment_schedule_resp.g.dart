// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_repayment_schedule_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateRepaymentScheduleResp _$GenerateRepaymentScheduleRespFromJson(
        Map<String, dynamic> json) =>
    GenerateRepaymentScheduleResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GenerateRepaymentScheduleRespToJson(
        GenerateRepaymentScheduleResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      totalAmount: (json['totalAmount'] as num?)?.toDouble(),
      bankIRR: json['bankIRR'] as String?,
      customerIRR: json['customerIRR'] as String?,
      repaymentScheduleDetails: (json['installmentDetails'] as List<dynamic>?)
              ?.map((e) =>
                  RepaymentScheduleDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'totalAmount': instance.totalAmount,
      'bankIRR': instance.bankIRR,
      'customerIRR': instance.customerIRR,
      'installmentDetails': instance.repaymentScheduleDetails,
    };

RepaymentScheduleDetail _$RepaymentScheduleDetailFromJson(
        Map<String, dynamic> json) =>
    RepaymentScheduleDetail(
      installmentNo: (json['installmentNo'] as num).toInt(),
      installmentDate: json['installmentDate'] as String,
      installmentAmount: (json['installmentAmount'] as num).toDouble(),
      minimumInstallmentAmount:
          (json['minimumInstallmentAmount'] as num?)?.toDouble(),
      valid: json['valid'] as bool?,
    );

Map<String, dynamic> _$RepaymentScheduleDetailToJson(
        RepaymentScheduleDetail instance) =>
    <String, dynamic>{
      'installmentNo': instance.installmentNo,
      'installmentDate': instance.installmentDate,
      'installmentAmount': instance.installmentAmount,
      'minimumInstallmentAmount': instance.minimumInstallmentAmount,
      'valid': instance.valid,
    };
