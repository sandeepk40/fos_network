// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repayment_form_data_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RepaymentFormDataResp _$RepaymentFormDataRespFromJson(
        Map<String, dynamic> json) =>
    RepaymentFormDataResp(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : RepaymentFormData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RepaymentFormDataRespToJson(
        RepaymentFormDataResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

RepaymentFormData _$RepaymentFormDataFromJson(Map<String, dynamic> json) =>
    RepaymentFormData(
      json['repaymentFrequency'] as String,
      (json['dueDay'] as num).toInt(),
      json['firstInstalmentMonth'] as String,
      json['instalmentType'] as String,
      json['instalmentMode'] as String,
      (json['amount'] as num).toDouble(),
      (json['rate'] as num).toDouble(),
      (json['tenure'] as num).toInt(),
      json['nonEquatedBaseOn'] as String?,
      (json['customerRate'] as num).toDouble(),
      json['dealerSubvention'] as String,
      json['creditDays'] as String,
      (json['gradeSlabParam'] as List<dynamic>)
          .map((e) => GradeSlabData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RepaymentFormDataToJson(RepaymentFormData instance) =>
    <String, dynamic>{
      'repaymentFrequency': instance.repaymentFrequency,
      'dueDay': instance.dueDay,
      'firstInstalmentMonth': instance.firstInstalmentMonth,
      'instalmentType': instance.instalmentType,
      'instalmentMode': instance.instalmentMode,
      'amount': instance.amount,
      'rate': instance.rate,
      'tenure': instance.tenure,
      'nonEquatedBaseOn': instance.nonEquatedBaseOn,
      'customerRate': instance.customerRate,
      'dealerSubvention': instance.dealerSubvention,
      'creditDays': instance.creditDays,
      'gradeSlabParam': instance.gradeSlabParam,
    };

GradeSlabData _$GradeSlabDataFromJson(Map<String, dynamic> json) =>
    GradeSlabData(
      fromInstallmentNO: json['fromInstallmentNO'] as String,
      toInstallmentNO: json['toInstallmentNO'] as String,
      rateRecoveryInstallmentAmount:
          (json['rateRecoveryInstallmentAmount'] as num).toDouble(),
    );

Map<String, dynamic> _$GradeSlabDataToJson(GradeSlabData instance) =>
    <String, dynamic>{
      'fromInstallmentNO': instance.fromInstallmentNO,
      'toInstallmentNO': instance.toInstallmentNO,
      'rateRecoveryInstallmentAmount': instance.rateRecoveryInstallmentAmount,
    };
