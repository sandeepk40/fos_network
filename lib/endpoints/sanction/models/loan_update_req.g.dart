// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_update_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoanUpdateReq _$LoanUpdateReqFromJson(Map<String, dynamic> json) =>
    LoanUpdateReq(
      requestedLoanAmount: (json['requestedLoanAmount'] as num).toDouble(),
      loanTenure: json['loanTenure'] as String?,
    );

Map<String, dynamic> _$LoanUpdateReqToJson(LoanUpdateReq instance) =>
    <String, dynamic>{
      'requestedLoanAmount': instance.requestedLoanAmount,
      'loanTenure': instance.loanTenure,
    };
