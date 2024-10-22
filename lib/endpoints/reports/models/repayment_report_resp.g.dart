// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repayment_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RepaymentReportResponse _$RepaymentReportResponseFromJson(
        Map<String, dynamic> json) =>
    RepaymentReportResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : RepaymentReportData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RepaymentReportResponseToJson(
        RepaymentReportResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

RepaymentReportData _$RepaymentReportDataFromJson(Map<String, dynamic> json) =>
    RepaymentReportData(
      input: RepaymentInput.fromJson(json['input'] as Map<String, dynamic>),
      result: EMIDetails.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RepaymentReportDataToJson(
        RepaymentReportData instance) =>
    <String, dynamic>{
      'input': instance.input,
      'result': instance.result,
    };

RepaymentInput _$RepaymentInputFromJson(Map<String, dynamic> json) =>
    RepaymentInput(
      brokenPeriodAdjustment: json['brokenPeriodAdjustment'] as String,
      dueDay: json['dueDay'] as int,
      amountSanctioned: (json['amountSanctioned'] as num).toDouble(),
      firstInstallmentMonth: json['firstInstallmentMonth'] as String,
      installmentMode: json['installmentMode'] as String,
      interestChargeType: json['interestChargeType'] as String,
      moratorium: json['moratorium'] as String,
      rate: (json['rate'] as num).toDouble(),
      repaymentFrequency: json['repaymentFrequency'] as String,
      tenure: json['tenure'] as int,
      installmentType: json['installmentType'] as String,
    );

Map<String, dynamic> _$RepaymentInputToJson(RepaymentInput instance) =>
    <String, dynamic>{
      'brokenPeriodAdjustment': instance.brokenPeriodAdjustment,
      'dueDay': instance.dueDay,
      'amountSanctioned': instance.amountSanctioned,
      'firstInstallmentMonth': instance.firstInstallmentMonth,
      'installmentMode': instance.installmentMode,
      'interestChargeType': instance.interestChargeType,
      'moratorium': instance.moratorium,
      'rate': instance.rate,
      'repaymentFrequency': instance.repaymentFrequency,
      'tenure': instance.tenure,
      'installmentType': instance.installmentType,
    };

EMIDetails _$EMIDetailsFromJson(Map<String, dynamic> json) => EMIDetails(
      installmentDetails: (json['installmentDetails'] as List<dynamic>)
          .map((e) => InstallmentDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      installmentsStructure: (json['installmentsStructure'] as List<dynamic>)
          .map((e) => InstallmentsStructure.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EMIDetailsToJson(EMIDetails instance) =>
    <String, dynamic>{
      'installmentDetails': instance.installmentDetails,
      'installmentsStructure': instance.installmentsStructure,
    };

InstallmentDetail _$InstallmentDetailFromJson(Map<String, dynamic> json) =>
    InstallmentDetail(
      installmentId: json['installmentId'] as String,
      installmentNo: json['installmentNo'] as int,
      installmentDate: json['installmentDate'] as String,
      installmentAmount: (json['installmentAmount'] as num).toDouble(),
    );

Map<String, dynamic> _$InstallmentDetailToJson(InstallmentDetail instance) =>
    <String, dynamic>{
      'installmentId': instance.installmentId,
      'installmentNo': instance.installmentNo,
      'installmentDate': instance.installmentDate,
      'installmentAmount': instance.installmentAmount,
    };

InstallmentsStructure _$InstallmentsStructureFromJson(
        Map<String, dynamic> json) =>
    InstallmentsStructure(
      installmentAmount: json['installmentAmount'] as int,
      fromInstallmentNo: json['fromInstallmentNo'] as int,
      toInstallmentNo: json['toInstallmentNo'] as int,
    );

Map<String, dynamic> _$InstallmentsStructureToJson(
        InstallmentsStructure instance) =>
    <String, dynamic>{
      'installmentAmount': instance.installmentAmount,
      'fromInstallmentNo': instance.fromInstallmentNo,
      'toInstallmentNo': instance.toInstallmentNo,
    };
