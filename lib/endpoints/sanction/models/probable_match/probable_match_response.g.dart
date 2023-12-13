// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'probable_match_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProbableMatchResp _$ProbableMatchRespFromJson(Map<String, dynamic> json) =>
    ProbableMatchResp(
      data: json['data'] == null
          ? null
          : ProbableMatch.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProbableMatchRespToJson(ProbableMatchResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

ProbableMatch _$ProbableMatchFromJson(Map<String, dynamic> json) =>
    ProbableMatch(
      json['matchCount'] as String?,
      json['customerName'] as String?,
      json['applicationId'] as String?,
      json['fatherName'] as String?,
      json['dob'] as String?,
      json['pan'] as String?,
      json['permanentAddress'] as String?,
      json['communicationAddress'] as String?,
      (json['dedupeMatches'] as List<dynamic>)
          .map((e) => DedupeMatch.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProbableMatchToJson(ProbableMatch instance) =>
    <String, dynamic>{
      'matchCount': instance.matchCount,
      'customerName': instance.customerName,
      'applicationId': instance.applicationId,
      'fatherName': instance.fatherName,
      'dob': instance.dob,
      'pan': instance.pan,
      'permanentAddress': instance.permanentAddress,
      'communicationAddress': instance.communicationAddress,
      'dedupeMatches': instance.dedupeMatches,
    };

DedupeMatch _$DedupeMatchFromJson(Map<String, dynamic> json) => DedupeMatch(
      json['id'] as String?,
      json['entityName'] as String?,
      json['entityType'] as String?,
      json['clusterId'] as String?,
      json['fatherName'] as String?,
      json['dob'] as String?,
      json['matchType'] as String?,
      json['contractNumber'] as String?,
      json['customerId'] as String?,
      json['pan'] as String?,
      json['permanentAddress'] as String?,
      json['numberOfCustomerMatch'] as String?,
      json['totalMatchCount'] as String?,
      json['branch'] as String?,
      json['state'] as String?,
      json['npa'] as String?,
      json['contractStatus'] as String?,
      json['totalReceivable'] as String?,
      json['outstandingAmount'] as String?,
      json['ageing'] as String?,
      json['maxAgeTenure'] as String?,
      json['delinquencyFlag'] as bool,
      json['dedupeType'] as String?,
    );

Map<String, dynamic> _$DedupeMatchToJson(DedupeMatch instance) =>
    <String, dynamic>{
      'id': instance.id,
      'entityName': instance.entityName,
      'entityType': instance.entityType,
      'clusterId': instance.clusterId,
      'fatherName': instance.fatherName,
      'dob': instance.dob,
      'matchType': instance.matchType,
      'contractNumber': instance.contractNumber,
      'customerId': instance.customerId,
      'pan': instance.pan,
      'permanentAddress': instance.permanentAddress,
      'numberOfCustomerMatch': instance.numberOfCustomerMatch,
      'totalMatchCount': instance.totalMatchCount,
      'branch': instance.branch,
      'state': instance.state,
      'npa': instance.npa,
      'contractStatus': instance.contractStatus,
      'totalReceivable': instance.totalReceivable,
      'outstandingAmount': instance.outstandingAmount,
      'ageing': instance.ageing,
      'maxAgeTenure': instance.maxAgeTenure,
      'delinquencyFlag': instance.delinquencyFlag,
      'dedupeType': instance.dedupeType,
    };
