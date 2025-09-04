// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_vahan_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyVahanResp _$VerifyVahanRespFromJson(Map<String, dynamic> json) =>
    VerifyVahanResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : VerifyVahanData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyVahanRespToJson(VerifyVahanResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

VerifyVahanData _$VerifyVahanDataFromJson(Map<String, dynamic> json) =>
    VerifyVahanData(
      result: json['result'] == null
          ? null
          : VerifyVahanResultsData.fromJson(
              json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyVahanDataToJson(VerifyVahanData instance) =>
    <String, dynamic>{
      'result': instance.result,
    };

VerifyVahanResultsData _$VerifyVahanResultsDataFromJson(
        Map<String, dynamic> json) =>
    VerifyVahanResultsData(
      insurance: json['insurance'] == null
          ? null
          : VerifyVahanInsuranceData.fromJson(
              json['insurance'] as Map<String, dynamic>),
      financer: json['financer'] as String? ?? '',
      rcEngineNumber: json['rc_engine_number'] as String? ?? '',
      rcChassisNumber: json['rc_chassis_number'] as String? ?? '',
      ownerName: json['user_name'] as String? ?? '',
      state: json['state'] as String? ?? '',
      rcRegistrationLocation: json['rc_registration_location'] as String? ?? '',
      vehicleMakerDescription:
          json['vehicle_maker_description'] as String? ?? '',
      vehicleFuelDescription: json['vehicle_fuel_description'] as String? ?? '',
      city: json['city'] as String? ?? '',
      vehicleColor: json['vehicle_color'] as String? ?? '',
      rcExpiryDate: json['rc_expiry_date'] as String? ?? '',
      rcFitUpto: json['rc_fit_upto'] as String? ?? '',
      vehicleOwnerNumber: json['vehicle_owner_number'] as String? ?? '',
      rcRegistrationDate: json['rc_registration_date'] as String? ?? '',
      vehicleManufacturedDate:
          json['vehicle_manufactured_date'] as String? ?? '',
      vehicleMakeModel: json['vehicle_make_model'] as String? ?? '',
      rcTaxUpto: json['rc_tax_upto'] as String? ?? '',
      pdfProfileFile: json['pdf_profile_file'] as String? ?? '',
    );

Map<String, dynamic> _$VerifyVahanResultsDataToJson(
        VerifyVahanResultsData instance) =>
    <String, dynamic>{
      'rc_engine_number': instance.rcEngineNumber,
      'rc_chassis_number': instance.rcChassisNumber,
      'user_name': instance.ownerName,
      'insurance': instance.insurance,
      'state': instance.state,
      'vehicle_maker_description': instance.vehicleMakerDescription,
      'vehicle_fuel_description': instance.vehicleFuelDescription,
      'city': instance.city,
      'rc_registration_location': instance.rcRegistrationLocation,
      'vehicle_color': instance.vehicleColor,
      'rc_expiry_date': instance.rcExpiryDate,
      'rc_tax_upto': instance.rcTaxUpto,
      'rc_fit_upto': instance.rcFitUpto,
      'vehicle_owner_number': instance.vehicleOwnerNumber,
      'rc_registration_date': instance.rcRegistrationDate,
      'vehicle_manufactured_date': instance.vehicleManufacturedDate,
      'vehicle_make_model': instance.vehicleMakeModel,
      'financer': instance.financer,
      'pdf_profile_file': instance.pdfProfileFile,
    };

VerifyVahanInsuranceData _$VerifyVahanInsuranceDataFromJson(
        Map<String, dynamic> json) =>
    VerifyVahanInsuranceData(
      company: json['company'] as String? ?? '',
      expiryDate: json['expiry_date'] as String? ?? '',
      policyNumber: json['policy_number'] as String? ?? '',
    );

Map<String, dynamic> _$VerifyVahanInsuranceDataToJson(
        VerifyVahanInsuranceData instance) =>
    <String, dynamic>{
      'company': instance.company,
      'expiry_date': instance.expiryDate,
      'policy_number': instance.policyNumber,
    };
