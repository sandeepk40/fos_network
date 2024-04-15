// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_address_proof_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentAddressProofData _$CurrentAddressProofDataFromJson(
        Map<String, dynamic> json) =>
    CurrentAddressProofData(
      idfyResponse: json['idfyResponse'] == null
          ? null
          : CurrentAddressProofDetails.fromJson(
              json['idfyResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CurrentAddressProofDataToJson(
        CurrentAddressProofData instance) =>
    <String, dynamic>{
      'idfyResponse': instance.idfyResponse,
    };
