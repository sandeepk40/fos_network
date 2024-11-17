// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soa_analysis_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SOAAnalysisRequest _$SOAAnalysisRequestFromJson(Map<String, dynamic> json) =>
    SOAAnalysisRequest(
      nameOfTheFinancier: json['nameOfTheFinancier'] as String,
      loanAmount: (json['loanAmount'] as num).toInt(),
      tenure: (json['tenure'] as num).toInt(),
      existingEMIAmount: (json['existingEMIAmount'] as num).toInt(),
      numberOfEMIsPaid: (json['numberOfEMIsPaid'] as num).toInt(),
      emiAmount: (json['emiAmount'] as num).toInt(),
      balancePrincipal: (json['balancePrincipal'] as num).toInt(),
      repaymentBankAccount: json['repaymentBankAccount'] as String,
      uploadSOADoc:
          UploadSOADoc.fromJson(json['uploadSOAList'] as Map<String, dynamic>),
      isOtherFinancialLoanSOA: json['isOtherFinancialLoanSOA'] as bool,
      isOtherAnyDPDInstanceInSOAOrRepayment:
          json['isOtherAnyDPDInstanceInSOAOrRepayment'] as bool,
      dpdSummary: (json['dpdSummary'] as List<dynamic>)
          .map((e) => DPDSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SOAAnalysisRequestToJson(SOAAnalysisRequest instance) =>
    <String, dynamic>{
      'nameOfTheFinancier': instance.nameOfTheFinancier,
      'loanAmount': instance.loanAmount,
      'tenure': instance.tenure,
      'existingEMIAmount': instance.existingEMIAmount,
      'numberOfEMIsPaid': instance.numberOfEMIsPaid,
      'emiAmount': instance.emiAmount,
      'balancePrincipal': instance.balancePrincipal,
      'repaymentBankAccount': instance.repaymentBankAccount,
      'uploadSOAList': instance.uploadSOADoc.toJson(),
      'isOtherFinancialLoanSOA': instance.isOtherFinancialLoanSOA,
      'isOtherAnyDPDInstanceInSOAOrRepayment':
          instance.isOtherAnyDPDInstanceInSOAOrRepayment,
      'dpdSummary': instance.dpdSummary.map((e) => e.toJson()).toList(),
    };

UploadSOADoc _$UploadSOADocFromJson(Map<String, dynamic> json) => UploadSOADoc(
      imageTitle: json['imageTitle'] as String,
      imageDocId: (json['imageDocId'] as num).toInt(),
      imageName: json['imageName'] as String,
    );

Map<String, dynamic> _$UploadSOADocToJson(UploadSOADoc instance) =>
    <String, dynamic>{
      'imageTitle': instance.imageTitle,
      'imageDocId': instance.imageDocId,
      'imageName': instance.imageName,
    };

DPDSummary _$DPDSummaryFromJson(Map<String, dynamic> json) => DPDSummary(
      recentLoanPeriod: json['recentLoanPeriod'] as String,
      dpdBucket: json['dpdBucket'] as String,
      numberOfInstance: (json['numberOfInstance'] as num).toInt(),
    );

Map<String, dynamic> _$DPDSummaryToJson(DPDSummary instance) =>
    <String, dynamic>{
      'recentLoanPeriod': instance.recentLoanPeriod,
      'dpdBucket': instance.dpdBucket,
      'numberOfInstance': instance.numberOfInstance,
    };
