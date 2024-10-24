// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emi_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmiDetailsResp _$EmiDetailsRespFromJson(Map<String, dynamic> json) =>
    EmiDetailsResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : DataResp.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EmiDetailsRespToJson(EmiDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

DataResp _$DataRespFromJson(Map<String, dynamic> json) => DataResp(
      repaymentId: json['repaymentId'] as String?,
      emiAmount: (json['emiAmount'] as num?)?.toDouble(),
      emiCount: (json['emiCount'] as num?)?.toInt(),
      brokenPeriodAdjustment: json['brokenPeriodAdjustment'] as String?,
      dueDay: (json['dueDay'] as num?)?.toInt(),
      amountSanctioned: (json['amountSanctioned'] as num?)?.toDouble(),
      processingFee: (json['processingFee'] as num?)?.toDouble(),
      firstInstallmentMonth: json['firstInstallmentMonth'] as String?,
      installmentMode: json['installmentMode'] as String?,
      interestChargeType: json['interestChargeType'] as String?,
      moratorium: json['moratorium'] as String?,
      rate: (json['rate'] as num?)?.toDouble(),
      repaymentFrequency: json['repaymentFrequency'] as String?,
      tenure: (json['tenure'] as num?)?.toInt(),
      installmentType: json['installmentType'] as String?,
    );

Map<String, dynamic> _$DataRespToJson(DataResp instance) => <String, dynamic>{
      'repaymentId': instance.repaymentId,
      'emiAmount': instance.emiAmount,
      'emiCount': instance.emiCount,
      'brokenPeriodAdjustment': instance.brokenPeriodAdjustment,
      'dueDay': instance.dueDay,
      'amountSanctioned': instance.amountSanctioned,
      'processingFee': instance.processingFee,
      'firstInstallmentMonth': instance.firstInstallmentMonth,
      'installmentMode': instance.installmentMode,
      'interestChargeType': instance.interestChargeType,
      'rate': instance.rate,
      'moratorium': instance.moratorium,
      'repaymentFrequency': instance.repaymentFrequency,
      'tenure': instance.tenure,
      'installmentType': instance.installmentType,
    };
