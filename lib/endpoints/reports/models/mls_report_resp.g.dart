// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mls_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MLSReportResponse _$MLSReportResponseFromJson(Map<String, dynamic> json) =>
    MLSReportResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : MLSReportData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MLSReportResponseToJson(MLSReportResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

MLSReportData _$MLSReportDataFromJson(Map<String, dynamic> json) =>
    MLSReportData(
      input: MLSInput.fromJson(json['input'] as Map<String, dynamic>),
      result: MLSResult.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MLSReportDataToJson(MLSReportData instance) =>
    <String, dynamic>{
      'input': instance.input,
      'result': instance.result,
    };

MLSInput _$MLSInputFromJson(Map<String, dynamic> json) => MLSInput(
      applicationDate: json['applicationDate'] as String,
      applicationNo: json['applicationNo'] as String,
      applicantName: json['applicantName'] as String,
      mobileNo: json['mobileNo'] as String,
      applicantDob: json['applicantDob'] as String,
      financeAmount: (json['financeAmount'] as num).toDouble(),
      loanTenure: (json['loanTenure'] as num).toDouble(),
    );

Map<String, dynamic> _$MLSInputToJson(MLSInput instance) => <String, dynamic>{
      'applicationDate': instance.applicationDate,
      'applicationNo': instance.applicationNo,
      'applicantName': instance.applicantName,
      'mobileNo': instance.mobileNo,
      'applicantDob': instance.applicantDob,
      'financeAmount': instance.financeAmount,
      'loanTenure': instance.loanTenure,
    };

MLSResult _$MLSResultFromJson(Map<String, dynamic> json) => MLSResult(
      premiumAmount: (json['premiumAmount'] as num).toDouble(),
      insuranceCompany: json['insuranceCompany'] as String,
      miblProduct: json['miblProduct'] as String,
      insuredBy: json['insuredBy '] as String,
      insuredType: json['insuredType'] as String,
    );

Map<String, dynamic> _$MLSResultToJson(MLSResult instance) => <String, dynamic>{
      'premiumAmount': instance.premiumAmount,
      'insuranceCompany': instance.insuranceCompany,
      'miblProduct': instance.miblProduct,
      'insuredBy ': instance.insuredBy,
      'insuredType': instance.insuredType,
    };
