// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_fetch_reponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FetchLocationDistanceResponse _$FetchLocationDistanceResponseFromJson(
        Map<String, dynamic> json) =>
    FetchLocationDistanceResponse(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : FetchLocationDistanceLegs.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FetchLocationDistanceResponseToJson(
        FetchLocationDistanceResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

FetchLocationDistanceResponseData _$FetchLocationDistanceResponseDataFromJson(
        Map<String, dynamic> json) =>
    FetchLocationDistanceResponseData(
      routes: (json['routes'] as List<dynamic>)
          .map((e) =>
              FetchLocationDistanceRoutes.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FetchLocationDistanceResponseDataToJson(
        FetchLocationDistanceResponseData instance) =>
    <String, dynamic>{
      'routes': instance.routes,
    };

FetchLocationDistanceRoutes _$FetchLocationDistanceRoutesFromJson(
        Map<String, dynamic> json) =>
    FetchLocationDistanceRoutes(
      legs: (json['legs'] as List<dynamic>)
          .map((e) =>
              FetchLocationDistanceLegs.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FetchLocationDistanceRoutesToJson(
        FetchLocationDistanceRoutes instance) =>
    <String, dynamic>{
      'legs': instance.legs,
    };

FetchLocationDistanceLegs _$FetchLocationDistanceLegsFromJson(
        Map<String, dynamic> json) =>
    FetchLocationDistanceLegs(
      distance: FetchLocationDistance.fromJson(
          json['distance'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FetchLocationDistanceLegsToJson(
        FetchLocationDistanceLegs instance) =>
    <String, dynamic>{
      'distance': instance.distance,
    };

FetchLocationDistance _$FetchLocationDistanceFromJson(
        Map<String, dynamic> json) =>
    FetchLocationDistance(
      text: json['text'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$FetchLocationDistanceToJson(
        FetchLocationDistance instance) =>
    <String, dynamic>{
      'text': instance.text,
      'value': instance.value,
    };
