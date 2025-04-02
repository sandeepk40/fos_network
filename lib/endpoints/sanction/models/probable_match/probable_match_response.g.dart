// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'probable_match_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProbableMatch _$ProbableMatchFromJson(Map<String, dynamic> json) =>
    ProbableMatch(
      json['matchCount'] as String?,
      json['matchType'] as String?,
      json['customerName'] as String?,
      json['customerId'] as String?,
      json['customerType'] as String?,
      json['applicationId'] as String?,
      json['fatherName'] as String?,
      json['dob'] as String?,
      json['pan'] as String?,
      json['permanentAddress'] as String?,
      json['communicationAddress'] as String?,
      json['comment'] as String?,
      (json['dedupeMatches'] as List<dynamic>)
          .map((e) => DedupeMatch.fromJson(e as Map<String, dynamic>))
          .toList(),
    )
      ..mergedUcicId = json['mergedUcicId'] as String?
      ..phoneDistinctUcicCount = json['phoneDistinctUcicCount'] as String?
      ..phoneDistinctUcics = json['phoneDistinctUcics'] as String?;

Map<String, dynamic> _$ProbableMatchToJson(ProbableMatch instance) =>
    <String, dynamic>{
      'matchCount': instance.matchCount,
      'matchType': instance.matchType,
      'customerName': instance.customerName,
      'customerId': instance.customerId,
      'customerType': instance.customerType,
      'applicationId': instance.applicationId,
      'fatherName': instance.fatherName,
      'dob': instance.dob,
      'pan': instance.pan,
      'permanentAddress': instance.permanentAddress,
      'communicationAddress': instance.communicationAddress,
      'comment': instance.comment,
      'mergedUcicId': instance.mergedUcicId,
      'dedupeMatches': instance.dedupeMatches,
      'phoneDistinctUcicCount': instance.phoneDistinctUcicCount,
      'phoneDistinctUcics': instance.phoneDistinctUcics,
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
      json['delinquencyFlag'] as bool,
      (json['exposure'] as List<dynamic>?)
          ?.map((e) => Exposure.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['selected'] as bool?,
      json['dedupeType'] as String?,
      json['riskAlert'] as String?,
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
      'delinquencyFlag': instance.delinquencyFlag,
      'dedupeType': instance.dedupeType,
      'selected': instance.selected,
      'exposure': instance.exposure,
      'riskAlert': instance.riskAlert,
    };

Exposure _$ExposureFromJson(Map<String, dynamic> json) => Exposure(
      json['branch'] as String?,
      json['state'] as String?,
      json['npa'] as String?,
      json['contractStatus'] as String?,
      json['totalReceivable'] as String?,
      json['outstandingAmount'] as String?,
      json['ageing'] as String?,
      json['maxAge'] as String?,
      json['contractNumber'] as String?,
      json['tenure'] as String?,
      json['regionName'] as String?,
    );

Map<String, dynamic> _$ExposureToJson(Exposure instance) => <String, dynamic>{
      'branch': instance.branch,
      'state': instance.state,
      'npa': instance.npa,
      'contractStatus': instance.contractStatus,
      'totalReceivable': instance.totalReceivable,
      'outstandingAmount': instance.outstandingAmount,
      'ageing': instance.ageing,
      'maxAge': instance.maxAge,
      'tenure': instance.tenure,
      'contractNumber': instance.contractNumber,
      'regionName': instance.regionName,
    };

DedupeDetailRespData _$DedupeDetailRespDataFromJson(
        Map<String, dynamic> json) =>
    DedupeDetailRespData(
      json['applicationId'] as String?,
      json['applicationStatus'] as String?,
      json['applicationStage'] as String?,
      (json['customerStatusResponses'] as List<dynamic>?)
          ?.map(
              (e) => CustomerStatusResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DedupeDetailRespDataToJson(
        DedupeDetailRespData instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'applicationStatus': instance.applicationStatus,
      'applicationStage': instance.applicationStage,
      'customerStatusResponses': instance.customerStatusResponse,
    };

CustomerStatusResponse _$CustomerStatusResponseFromJson(
        Map<String, dynamic> json) =>
    CustomerStatusResponse(
      json['leadId'] as String?,
      json['applicantId'] as String?,
      json['customerId'] as String?,
      json['customerStatus'] as String?,
      json['customerType'] as String?,
    );

Map<String, dynamic> _$CustomerStatusResponseToJson(
        CustomerStatusResponse instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicantId': instance.applicantId,
      'customerId': instance.customerId,
      'customerStatus': instance.customerStatus,
      'customerType': instance.customerType,
    };
