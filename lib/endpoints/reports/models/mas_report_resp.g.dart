// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mas_report_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MASReportResponse _$MASReportResponseFromJson(Map<String, dynamic> json) =>
    MASReportResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : MASReportData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MASReportResponseToJson(MASReportResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

MASReportData _$MASReportDataFromJson(Map<String, dynamic> json) =>
    MASReportData(
      input: MASInput.fromJson(json['input'] as Map<String, dynamic>),
      result: MASResult.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MASReportDataToJson(MASReportData instance) =>
    <String, dynamic>{
      'input': instance.input,
      'result': instance.result,
    };

MASInput _$MASInputFromJson(Map<String, dynamic> json) => MASInput(
      masApplicable: json['masApplicable'] as String,
      planOptions: json['planOptions'] as String,
      coverType: json['coverType'] as String,
      coverageOptions: json['coverageOptions'] as String,
      applicantName: json['customerName'] as String,
      applicantGender: json['applicantGender'] as String,
      applicantDob: json['applicantDob'] as String,
      mobileNo: json['mobileNo'] as String,
      applicationDate: json['applicationDate'] as String,
      loanTenure: json['loanTenure'] as String,
      vertical: json['vertical'] as String,
      nomineeName: json['nomineeName'] as String,
      nomineeGender: json['nomineeGender'] as String,
      nomineeDob: json['nomineeDob'] as String,
      nomineeAge: (json['nomineeAge'] as num).toInt(),
      nomineeRelation: json['nomineeRelation'] as String,
      sumAssured: (json['sumAssured'] as num).toDouble(),
      insured: (json['insured'] as List<dynamic>)
          .map((e) => Insured.fromJson(e as Map<String, dynamic>))
          .toList(),
      applicationNo: json['applicationNo'] as String? ?? '',
      addInsuranceToLoan: json['addInsuranceToLoan'] as bool? ?? false,
    );

Map<String, dynamic> _$MASInputToJson(MASInput instance) => <String, dynamic>{
      'masApplicable': instance.masApplicable,
      'planOptions': instance.planOptions,
      'coverType': instance.coverType,
      'coverageOptions': instance.coverageOptions,
      'customerName': instance.applicantName,
      'applicantGender': instance.applicantGender,
      'applicantDob': instance.applicantDob,
      'mobileNo': instance.mobileNo,
      'applicationDate': instance.applicationDate,
      'loanTenure': instance.loanTenure,
      'vertical': instance.vertical,
      'nomineeName': instance.nomineeName,
      'nomineeGender': instance.nomineeGender,
      'nomineeDob': instance.nomineeDob,
      'nomineeAge': instance.nomineeAge,
      'nomineeRelation': instance.nomineeRelation,
      'sumAssured': instance.sumAssured,
      'insured': instance.insured,
      'applicationNo': instance.applicationNo,
      'addInsuranceToLoan': instance.addInsuranceToLoan,
    };

Insured _$InsuredFromJson(Map<String, dynamic> json) => Insured(
      insuredName: json['insuredName'] as String,
      insuredDOB: json['dob'] as String,
      insuredGender: json['insuredGender'] as String,
      insuredRelationship: json['relationWithApplicant'] as String,
    );

Map<String, dynamic> _$InsuredToJson(Insured instance) => <String, dynamic>{
      'insuredName': instance.insuredName,
      'dob': instance.insuredDOB,
      'insuredGender': instance.insuredGender,
      'relationWithApplicant': instance.insuredRelationship,
    };

MASResult _$MASResultFromJson(Map<String, dynamic> json) => MASResult(
      premiumAmount: (json['premiumAmount'] as num).toDouble(),
      insuranceCompany: json['insuranceCompany'] as String,
    );

Map<String, dynamic> _$MASResultToJson(MASResult instance) => <String, dynamic>{
      'premiumAmount': instance.premiumAmount,
      'insuranceCompany': instance.insuranceCompany,
    };
