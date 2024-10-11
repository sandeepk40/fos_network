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
      tenure: json['tenure'] as int,
          // nonEquatedBaseOn: json['nonEquatedBaseOn'] as int,
          // tenure: json['tenure'] as int,
    );

Map<String, dynamic> _$GenerateRepaymentScheduleReqToJson(
        GenerateRepaymentScheduleReq instance) =>
    <String, dynamic>{
      'repaymentFrequency': instance.repaymentFrequency,
      'dueDay': instance.dueDay,
      'firstInstalmentMonth': instance.firstInstalmentMonth,
      'instalmentType': instance.instalmentType,
      'instalmentMode': instance.instalmentMode,
      'loanApplicationId': instance.loanApplicationId,
      'amount': instance.amount,
      'rate': instance.rate,
      'tenure': instance.tenure,
    };
