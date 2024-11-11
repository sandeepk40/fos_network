// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deviations_and_conditions_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviationsAndConditionsReq _$DeviationsAndConditionsReqFromJson(
        Map<String, dynamic> json) =>
    DeviationsAndConditionsReq(
      deviationRequests: (json['deviationRequests'] as List<dynamic>)
          .map((e) => DeviationsReq.fromJson(e as Map<String, dynamic>))
          .toList(),
      conditionRequests: (json['conditionRequests'] as List<dynamic>)
          .map((e) => ConditionsReq.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DeviationsAndConditionsReqToJson(
        DeviationsAndConditionsReq instance) =>
    <String, dynamic>{
      'deviationRequests':
          instance.deviationRequests.map((e) => e.toJson()).toList(),
      'conditionRequests':
          instance.conditionRequests.map((e) => e.toJson()).toList(),
    };

DeviationsReq _$DeviationsReqFromJson(Map<String, dynamic> json) =>
    DeviationsReq(
      deviationCode: (json['deviationCode'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      remarks: json['remarks'] as String,
      docList:
          (json['docList'] as List<dynamic>).map((e) => e as String).toList(),
      deviationPersona: json['deviationPersona'] as String,
      customerId: json['customerId'] as String,
    );

Map<String, dynamic> _$DeviationsReqToJson(DeviationsReq instance) =>
    <String, dynamic>{
      'deviationPersona': instance.deviationPersona,
      'customerId': instance.customerId,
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
