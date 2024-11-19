// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soa_analysis_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SoaAnalysisSummaryResponse _$SoaAnalysisSummaryResponseFromJson(
        Map<String, dynamic> json) =>
    SoaAnalysisSummaryResponse(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : SoaAnalysisSummaryData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SoaAnalysisSummaryResponseToJson(
        SoaAnalysisSummaryResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

SoaAnalysisSummaryData _$SoaAnalysisSummaryDataFromJson(
        Map<String, dynamic> json) =>
    SoaAnalysisSummaryData(
      nameOfTheFinancier: json['nameOfTheFinancier'] as String,
      loanAmount: (json['loanAmount'] as num).toInt(),
      tenure: (json['tenure'] as num).toInt(),
      existingEMIAmount: (json['existingEMIAmount'] as num).toInt(),
      numberOfEMIsPaid: (json['numberOfEMIsPaid'] as num).toInt(),
      emiAmount: (json['emiAmount'] as num).toInt(),
      balancePrincipal: (json['balancePrincipal'] as num).toInt(),
      repaymentBankAccount: json['repaymentBankAccount'] as String,
      imageDocId: json['imageDocId'] as String,
      isOtherFinancialLoanSOA: json['isOtherFinancialLoanSOA'] as bool,
      isOtherAnyDPDInstanceInSOAOrRepayment:
          json['isOtherAnyDPDInstanceInSOAOrRepayment'] as bool,
      dpdSummary: (json['soaAnalysisDPDResponse'] as List<dynamic>)
          .map((e) => DPDSummaryResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SoaAnalysisSummaryDataToJson(
        SoaAnalysisSummaryData instance) =>
    <String, dynamic>{
      'nameOfTheFinancier': instance.nameOfTheFinancier,
      'loanAmount': instance.loanAmount,
      'tenure': instance.tenure,
      'existingEMIAmount': instance.existingEMIAmount,
      'numberOfEMIsPaid': instance.numberOfEMIsPaid,
      'emiAmount': instance.emiAmount,
      'balancePrincipal': instance.balancePrincipal,
      'repaymentBankAccount': instance.repaymentBankAccount,
      'imageDocId': instance.imageDocId,
      'isOtherFinancialLoanSOA': instance.isOtherFinancialLoanSOA,
      'isOtherAnyDPDInstanceInSOAOrRepayment':
          instance.isOtherAnyDPDInstanceInSOAOrRepayment,
      'soaAnalysisDPDResponse': instance.dpdSummary,
    };

DPDSummaryResponse _$DPDSummaryResponseFromJson(Map<String, dynamic> json) =>
    DPDSummaryResponse(
      recentLoanPeriod: json['recentLoanPeriod'] as String,
      dpdBucket: json['dpdBucket'] as String,
      numberOfInstance: (json['numberOfInstance'] as num).toInt(),
    );

Map<String, dynamic> _$DPDSummaryResponseToJson(DPDSummaryResponse instance) =>
    <String, dynamic>{
      'recentLoanPeriod': instance.recentLoanPeriod,
      'dpdBucket': instance.dpdBucket,
      'numberOfInstance': instance.numberOfInstance,
    };
