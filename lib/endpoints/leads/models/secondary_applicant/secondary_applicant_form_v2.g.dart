// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'secondary_applicant_form_v2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SecondaryApplicantFormV2 _$SecondaryApplicantFormV2FromJson(
        Map<String, dynamic> json) =>
    SecondaryApplicantFormV2(
      title: json['title'] as String,
      template: json['template'] as String,
      jsonKey: json['jsonKey'] as String,
      isVisible: json['isVisible'] as bool,
      fields: (json['fields'] as List<dynamic>)
          .map((e) => LeadFields.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SecondaryApplicantFormV2ToJson(
        SecondaryApplicantFormV2 instance) =>
    <String, dynamic>{
      'title': instance.title,
      'template': instance.template,
      'jsonKey': instance.jsonKey,
      'isVisible': instance.isVisible,
      'fields': instance.fields,
    };
