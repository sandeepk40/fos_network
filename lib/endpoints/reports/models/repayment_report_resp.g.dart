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
      repaymentId: json['repaymentId'] as String?,
      emiAmount: (json['emiAmount'] as num?)?.toDouble(),
      emiCount: (json['emiCount'] as num?)?.toInt(),
      brokenPeriodAdjustment: json['brokenPeriodAdjustment'] as String?,
      dueDay: (json['dueDay'] as num).toInt(),
      amountSanctioned: (json['amountSanctioned'] as num?)?.toDouble(),
      processingFee: (json['processingFee'] as num?)?.toDouble(),
      firstInstallmentMonth: json['firstInstallmentMonth'] as String,
      installmentMode: json['installmentMode'] as String,
      interestChargeType: json['interestChargeType'] as String?,
      moratorium: json['moratorium'] as String?,
      rate: (json['rate'] as num).toDouble(),
      customerRate: (json['customerRate'] as num?)?.toDouble(),
      repaymentFrequency: json['repaymentFrequency'] as String,
      tenure: (json['tenure'] as num).toInt(),
      installmentType: json['installmentType'] as String,
      finnoneApplicationNumber: json['finnoneApplicationNumber'] as String?,
      finnoneCustomerNumber: json['finnoneCustomerNumber'] as String?,
      stampDutyFee: (json['stampDutyFee'] as num?)?.toDouble(),
      createdAt: json['createdAt'] as String?,
      nonEquatedBaseOn: json['nonEquatedBaseOn'] as String?,
      moratoriumHandling: json['moratoriumHandling'] as String?,
      moratoriumType: json['moratoriumType'] as String?,
      stockOnHand: json['stockOnHand'] as String?,
      parentContractNumber: json['parentContractNumber'] as String?,
      previousContractTenure: json['previousContractTenure'] as String?,
      averageEMI: (json['averageEMI'] as num?)?.toDouble(),
      creditDays: (json['creditDays'] as num).toInt(),
      dealerSubvention: json['dealerSubvention'] as String,
    );

Map<String, dynamic> _$RepaymentInputToJson(RepaymentInput instance) =>
    <String, dynamic>{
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
      'moratorium': instance.moratorium,
      'rate': instance.rate,
      'customerRate': instance.customerRate,
      'repaymentFrequency': instance.repaymentFrequency,
      'tenure': instance.tenure,
      'installmentType': instance.installmentType,
      'finnoneApplicationNumber': instance.finnoneApplicationNumber,
      'finnoneCustomerNumber': instance.finnoneCustomerNumber,
      'stampDutyFee': instance.stampDutyFee,
      'createdAt': instance.createdAt,
      'nonEquatedBaseOn': instance.nonEquatedBaseOn,
      'moratoriumHandling': instance.moratoriumHandling,
      'moratoriumType': instance.moratoriumType,
      'stockOnHand': instance.stockOnHand,
      'parentContractNumber': instance.parentContractNumber,
      'previousContractTenure': instance.previousContractTenure,
      'averageEMI': instance.averageEMI,
      'creditDays': instance.creditDays,
      'dealerSubvention': instance.dealerSubvention,
    };

EMIDetails _$EMIDetailsFromJson(Map<String, dynamic> json) => EMIDetails(
      customerIRR: json['customerIRR'] as String?,
      bankIRR: json['bankIRR'] as String?,
      amountSanctioned: (json['amountSanctioned'] as num?)?.toDouble(),
      tenure: (json['tenure'] as num?)?.toInt(),
      rate: (json['rate'] as num?)?.toDouble(),
      installmentType: json['installmentType'] as String?,
      installmentDetails: (json['installmentDetails'] as List<dynamic>)
          .map((e) => InstallmentDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      installmentsStructure: (json['installmentsStructure'] as List<dynamic>)
          .map((e) => InstallmentsStructure.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EMIDetailsToJson(EMIDetails instance) =>
    <String, dynamic>{
      'customerIRR': instance.customerIRR,
      'bankIRR': instance.bankIRR,
      'installmentType': instance.installmentType,
      'amountSanctioned': instance.amountSanctioned,
      'tenure': instance.tenure,
      'rate': instance.rate,
      'installmentDetails': instance.installmentDetails,
      'installmentsStructure': instance.installmentsStructure,
    };

InstallmentDetail _$InstallmentDetailFromJson(Map<String, dynamic> json) =>
    InstallmentDetail(
      installmentId: json['installmentId'] as String,
      installmentNo: (json['installmentNo'] as num).toInt(),
      installmentDate: json['installmentDate'] as String,
      installmentAmount: (json['installmentAmount'] as num).toDouble(),
      minimumInstallmentAmount:
          (json['minimumInstallmentAmount'] as num?)?.toDouble(),
      valid: json['valid'] as bool?,
    );

Map<String, dynamic> _$InstallmentDetailToJson(InstallmentDetail instance) =>
    <String, dynamic>{
      'installmentId': instance.installmentId,
      'installmentNo': instance.installmentNo,
      'installmentDate': instance.installmentDate,
      'minimumInstallmentAmount': instance.minimumInstallmentAmount,
      'valid': instance.valid,
      'installmentAmount': instance.installmentAmount,
    };

InstallmentsStructure _$InstallmentsStructureFromJson(
        Map<String, dynamic> json) =>
    InstallmentsStructure(
      installmentAmount: (json['installmentAmount'] as num).toInt(),
      fromInstallmentNo: (json['fromInstallmentNo'] as num).toInt(),
      toInstallmentNo: (json['toInstallmentNo'] as num).toInt(),
    );

Map<String, dynamic> _$InstallmentsStructureToJson(
        InstallmentsStructure instance) =>
    <String, dynamic>{
      'installmentAmount': instance.installmentAmount,
      'fromInstallmentNo': instance.fromInstallmentNo,
      'toInstallmentNo': instance.toInstallmentNo,
    };
