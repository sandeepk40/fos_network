// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_repayment_schedule_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateRepaymentScheduleReq _$GenerateRepaymentScheduleReqFromJson(
        Map<String, dynamic> json) =>
    GenerateRepaymentScheduleReq(
      repaymentFrequency: json['repaymentFrequency'] as String,
      dueDay: json['dueDay'] as String,
      firstInstalmentMonth: json['firstInstalmentMonth'] as String,
      instalmentType: json['instalmentType'] as String,
      instalmentMode: json['instalmentMode'] as String,
      loanApplicationId: json['loanApplicationId'] as String,
      amount: (json['amount'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      customerRate: (json['customerRate'] as num).toDouble(),
      tenure: json['tenure'] as int,
      nonEquatedBasedOn: json['nonEquatedBasedOn'] as String?,
      gradeSlabParamReq: (json['gradeSlabParam'] as List<dynamic>?)
          ?.map((e) => GradeSlabParamReq.fromJson(e as Map<String, dynamic>))
          .toList(),
      moratorium: json['moratorium'] as String, //TODO: Need to remove
    );

Map<String, dynamic> _$GenerateRepaymentScheduleReqToJson(
        GenerateRepaymentScheduleReq instance) =>
    <String, dynamic>{
      'repaymentFrequency': instance.repaymentFrequency.toUpperCase(),
      'dueDay': instance.dueDay,
      'firstInstalmentMonth': instance.firstInstalmentMonth.toUpperCase(),
      'instalmentType': instance.instalmentType,
      'instalmentMode': instance.instalmentMode,
      'loanApplicationId': instance.loanApplicationId,
      'moratorium': instance.moratorium,
      'amount': instance.amount,
      'rate': instance.rate,
      'customerRate': instance.customerRate,
      'tenure': instance.tenure,
      'nonEquatedBasedOn': instance.nonEquatedBasedOn,
      'gradeSlabParam':
          instance.gradeSlabParamReq?.map((e) => e.toJson()).toList(),
    };

GradeSlabParamReq _$GradeSlabParamReqFromJson(Map<String, dynamic> json) =>
    GradeSlabParamReq(
      fromInstallmentNO: json['fromInstallmentNO'] as String,
      toInstallmentNO: json['toInstallmentNO'] as String,
      rateRecoveryInstallmentAmount:
          json['rateRecoveryInstallmentAmount'] as String,
    );

Map<String, dynamic> _$GradeSlabParamReqToJson(GradeSlabParamReq instance) =>
    <String, dynamic>{
      'fromInstallmentNO': instance.fromInstallmentNO,
      'toInstallmentNO': instance.toInstallmentNO,
      'rateRecoveryInstallmentAmount': instance.rateRecoveryInstallmentAmount,
    };
