// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deviations_and_conditions_change_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviationsAndCondtionsChangeReq _$DeviationsAndCondtionsChangeReqFromJson(
        Map<String, dynamic> json) =>
    DeviationsAndCondtionsChangeReq(
      changeRequest: json['changeRequest'] as Map<String, dynamic>,
      deviationRequests: (json['deviationRequests'] as List<dynamic>)
          .map((e) => DeviationsReq.fromJson(e as Map<String, dynamic>))
          .toList(),
      conditionRequests: (json['conditionRequests'] as List<dynamic>)
          .map((e) => ConditionsReq.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DeviationsAndCondtionsChangeReqToJson(
        DeviationsAndCondtionsChangeReq instance) =>
    <String, dynamic>{
      'changeRequest': instance.changeRequest,
      'deviationRequests': instance.deviationRequests,
      'conditionRequests': instance.conditionRequests,
    };

DeviationsReq _$DeviationsReqFromJson(Map<String, dynamic> json) =>
    DeviationsReq(
      deviationCode: json['deviationCode'] as String,
      remarks: json['remarks'] as String,
      docList:
          (json['docList'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$DeviationsReqToJson(DeviationsReq instance) =>
    <String, dynamic>{
      'deviationCode': instance.deviationCode,
      'remarks': instance.remarks,
      'docList': instance.docList,
    };

ConditionsReq _$ConditionsReqFromJson(Map<String, dynamic> json) =>
    ConditionsReq(
      conditionKey: json['conditionKey'] as String,
      remarks: json['remarks'] as String,
      docList:
          (json['docList'] as List<dynamic>).map((e) => e as String).toList(),
      isAddedToDeviation: json['isAddedToDeviation'] as bool,
    );

Map<String, dynamic> _$ConditionsReqToJson(ConditionsReq instance) =>
    <String, dynamic>{
      'conditionKey': instance.conditionKey,
      'remarks': instance.remarks,
      'docList': instance.docList,
      'isAddedToDeviation': instance.isAddedToDeviation,
    };
