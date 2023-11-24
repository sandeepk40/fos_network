// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outcome_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OutcomeReqModel _$OutcomeReqModelFromJson(Map<String, dynamic> json) =>
    OutcomeReqModel(
      outcomeOption: json['cpvOutcome'] as String,
      fiRemarks: json['fiRemarks'] as String,
      nameofPersonMet: json['personMet'] as String,
      relationshipofPerson: json['relation'] as String,
    );

Map<String, dynamic> _$OutcomeReqModelToJson(OutcomeReqModel instance) =>
    <String, dynamic>{
      'cpvOutcome': instance.outcomeOption,
      'fiRemarks': instance.fiRemarks,
      'personMet': instance.nameofPersonMet,
      'relation': instance.relationshipofPerson,
    };
