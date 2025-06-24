// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_detail_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankDetailResponseModel _$BankDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    BankDetailResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : BankDetail.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BankDetailResponseModelToJson(
        BankDetailResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

BankDetail _$BankDetailFromJson(Map<String, dynamic> json) => BankDetail(
      id: json['id'] as String,
      bankName: json['bankName'] as String? ?? '',
      bankBranch: json['bankBranch'] as String? ?? '',
      neftCode: json['neftCode'] as String? ?? '',
      bankGroup: json['bankGroup'] as String? ?? '',
      rtgsCode: json['rtgsCode'] as String?,
      micrCode: json['micrCode'] as String? ?? '',
      bankNameCode: json['bankNameCode'] as String? ?? '',
      bankBranchCode: json['bankBranchCode'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      recStatus: json['recStatus'] as String? ?? '',
      paymentType: json['paymentType'] as String? ?? '',
      accLenNo: json['accLenNo'] as String? ?? '',
      achApplicable: json['achApplicable'] as String?,
      accountAggregatorEnabled:
          json['accountAggregatorEnabled'] as bool? ?? false,
      epdfEnabled: json['epdfEnabled'] as bool? ?? false,
      fipId: json['fipId'] as String? ?? '',
      perfiosInstitutionId: json['perfiosInstitutionId'] as String? ?? '',
    );

Map<String, dynamic> _$BankDetailToJson(BankDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bankName': instance.bankName,
      'bankBranch': instance.bankBranch,
      'neftCode': instance.neftCode,
      'bankGroup': instance.bankGroup,
      'rtgsCode': instance.rtgsCode,
      'micrCode': instance.micrCode,
      'bankNameCode': instance.bankNameCode,
      'bankBranchCode': instance.bankBranchCode,
      'userId': instance.userId,
      'recStatus': instance.recStatus,
      'paymentType': instance.paymentType,
      'accLenNo': instance.accLenNo,
      'achApplicable': instance.achApplicable,
      'accountAggregatorEnabled': instance.accountAggregatorEnabled,
      'epdfEnabled': instance.epdfEnabled,
      'fipId': instance.fipId,
      'perfiosInstitutionId': instance.perfiosInstitutionId,
    };
