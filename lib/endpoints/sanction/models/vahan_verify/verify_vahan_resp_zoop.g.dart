// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_vahan_resp_zoop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyVahanRespZoop _$VerifyVahanRespZoopFromJson(Map<String, dynamic> json) =>
    VerifyVahanRespZoop(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : VerifyVahanDataZoop.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyVahanRespZoopToJson(
        VerifyVahanRespZoop instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

VerifyVahanDataZoop _$VerifyVahanDataZoopFromJson(Map<String, dynamic> json) =>
    VerifyVahanDataZoop(
      serialNo: json['serialNo'] as String? ?? '',
      chassisNo: json['chassisNo'] as String? ?? '',
      engineNumber: json['engineNumber'] as String? ?? '',
      result: json['result'] == null
          ? null
          : ResultZoop.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyVahanDataZoopToJson(
        VerifyVahanDataZoop instance) =>
    <String, dynamic>{
      'serialNo': instance.serialNo,
      'chassisNo': instance.chassisNo,
      'engineNumber': instance.engineNumber,
      'result': instance.result,
    };

ResultZoop _$ResultZoopFromJson(Map<String, dynamic> json) => ResultZoop(
      rcChassisNumber: json['rc_chassis_number'] as String?,
      financer: json['financer'] as String?,
      userName: json['user_name'] as String?,
      manufacture: json['vehicle_maker_description'] as String?,
      hypothecationAvailable: json['hypothecationAvailable'] as bool?,
      documentId: json['documentId'] as String?,
      pdfProfileFile: json['pdf_profile_file'] as String?,
      vehicleFinanced: json['vehicle_financed'] as String?,
    )..vehicleMakeModel = json['vehicle_make_model'] as String?;

Map<String, dynamic> _$ResultZoopToJson(ResultZoop instance) =>
    <String, dynamic>{
      'financer': instance.financer,
      'user_name': instance.userName,
      'rc_chassis_number': instance.rcChassisNumber,
      'vehicle_financed': instance.vehicleFinanced,
      'vehicle_make_model': instance.vehicleMakeModel,
      'vehicle_maker_description': instance.manufacture,
      'hypothecationAvailable': instance.hypothecationAvailable,
      'documentId': instance.documentId,
      'pdf_profile_file': instance.pdfProfileFile,
    };
