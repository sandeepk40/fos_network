// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'secondary_applicant_form.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SecondaryApplicantForm _$SecondaryApplicantFormFromJson(
        Map<String, dynamic> json) =>
    SecondaryApplicantForm(
      title: json['title'] as String,
      fields: (json['fields'] as List<dynamic>)
          .map((e) => LeadFields.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SecondaryApplicantFormToJson(
        SecondaryApplicantForm instance) =>
    <String, dynamic>{
      'title': instance.title,
      'fields': instance.fields,
    };
