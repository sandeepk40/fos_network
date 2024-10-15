// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vahan_verify_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VahanVerifyRes _$VahanVerifyResFromJson(Map<String, dynamic> json) =>
    VahanVerifyRes(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => VahanResData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VahanVerifyResToJson(VahanVerifyRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

VahanResData _$VahanResDataFromJson(Map<String, dynamic> json) => VahanResData(
      action: json['action'] as String?,
      createdAt: json['created_at'] as String?,
      completedAt: json['completed_at'] as String?,
      groupId: json['group_id'] as String?,
      requestId: json['request_id'] as String?,
      type: json['type'] as String?,
      taskId: json['task_id'] as String?,
      status: json['status'] as String?,
      result: ResultData.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VahanResDataToJson(VahanResData instance) =>
    <String, dynamic>{
      'action': instance.action,
      'created_at': instance.createdAt,
      'completed_at': instance.completedAt,
      'group_id': instance.groupId,
      'request_id': instance.requestId,
      'type': instance.type,
      'task_id': instance.taskId,
      'status': instance.status,
      'result': instance.result,
    };

ResultData _$ResultDataFromJson(Map<String, dynamic> json) => ResultData(
      extractionOutput: ExtractionOutput.fromJson(
          json['extraction_output'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResultDataToJson(ResultData instance) =>
    <String, dynamic>{
      'extraction_output': instance.extractionOutput,
    };

ExtractionOutput _$ExtractionOutputFromJson(Map<String, dynamic> json) =>
    ExtractionOutput(
      nocValidUpto: json['noc_valid_upto'] as String?,
      seatingCapacity: json['seating_capacity'] as String?,
      registrationNumber: json['registration_number'] as String?,
      fitnessUpto: json['fitness_upto'] as String?,
      variant: json['variant'] as String?,
      npermitUpto: json['npermit_upto'] as String?,
      manufacturerModel: json['manufacturer_model'] as String?,
      standingCapacity: json['standing_capacity'] as String?,
      status: json['status'] as String?,
      isFinanced: json['is_financed'] as String?,
      statusMessage: json['status_message'] as String?,
      numberOfCylinder: json['number_of_cylinder'] as String?,
      colour: json['colour'] as String?,
      pucValidUpto: json['puc_valid_upto'] as String?,
      vehicleClass: json['vehicle_class'] as String?,
      permanentAddress: json['permanent_address'] as String?,
      permitNo: json['permit_no'] as String?,
      fatherName: json['father_name'] as String?,
      statusVerfyDate: json['status_verfy_date'] as String?,
      mYManufacturing: json['m_y_manufacturing'] as String?,
      registrationDate: json['registration_date'] as String?,
      grossVehicleWeight: json['gross_vehicle_weight'] as String?,
      registeredPlace: json['registered_place'] as String?,
      permitValidityUpto: json['permit_validity_upto'] as String?,
      insurancePolicyNo: json['insurance_policy_no'] as String?,
      nocDetails: json['noc_details'] as String?,
      npermitIssuedBy: json['npermit_issued_by'] as String?,
      sleeperCapacity: json['sleeper_capacity'] as String?,
      currentAddress: json['current_address'] as String?,
      statusVerification: json['status_verification'] as String?,
      permitType: json['permit_type'] as String?,
      nocStatus: json['noc_status'] as String?,
      maskedName: json['masked_name'] as String?,
      fuelType: json['fuel_type'] as String?,
      permitValidityFrom: json['permit_validity_from'] as String?,
      ownerName: json['owner_name'] as String?,
      pucNumber: json['puc_number'] as String?,
      ownerMobileNo: json['owner_mobile_no'] as String?,
      blacklistStatus: json['blacklist_status'] as String?,
      manufacturer: json['manufacturer'] as String?,
      permitIssueDate: json['permit_issue_date'] as String?,
      engineNumber: json['engine_number'] as String?,
      chassisNumber: json['chassis_number'] as String?,
      mvTaxUpto: json['mv_tax_upto'] as String?,
      bodyType: json['body_type'] as String?,
      unladdenWeight: json['unladden_weight'] as String?,
      insuranceName: json['insurance_name'] as String?,
      ownerSerialNumber: json['owner_serial_number'] as String?,
      vehicleCategory: json['vehicle_category'] as String?,
      nocIssueDate: json['noc_issue_date'] as String?,
      npermitNo: json['npermit_no'] as String?,
      cubicCapacity: json['cubic_capacity'] as String?,
      normsType: json['norms_type'] as String?,
      state: json['state'] as String?,
      insuranceValidity: json['insurance_validity'] as String?,
      financer: json['financer'] as String?,
      wheelbase: json['wheelbase'] as String?,
    );

Map<String, dynamic> _$ExtractionOutputToJson(ExtractionOutput instance) =>
    <String, dynamic>{
      'noc_valid_upto': instance.nocValidUpto,
      'registration_number': instance.registrationNumber,
      'seating_capacity': instance.seatingCapacity,
      'fitness_upto': instance.fitnessUpto,
      'variant': instance.variant,
      'npermit_upto': instance.npermitUpto,
      'manufacturer_model': instance.manufacturerModel,
      'standing_capacity': instance.standingCapacity,
      'status': instance.status,
      'is_financed': instance.isFinanced,
      'status_message': instance.statusMessage,
      'number_of_cylinder': instance.numberOfCylinder,
      'colour': instance.colour,
      'puc_valid_upto': instance.pucValidUpto,
      'vehicle_class': instance.vehicleClass,
      'permanent_address': instance.permanentAddress,
      'permit_no': instance.permitNo,
      'father_name': instance.fatherName,
      'status_verfy_date': instance.statusVerfyDate,
      'm_y_manufacturing': instance.mYManufacturing,
      'registration_date': instance.registrationDate,
      'gross_vehicle_weight': instance.grossVehicleWeight,
      'registered_place': instance.registeredPlace,
      'permit_validity_upto': instance.permitValidityUpto,
      'insurance_policy_no': instance.insurancePolicyNo,
      'noc_details': instance.nocDetails,
      'npermit_issued_by': instance.npermitIssuedBy,
      'sleeper_capacity': instance.sleeperCapacity,
      'current_address': instance.currentAddress,
      'status_verification': instance.statusVerification,
      'permit_type': instance.permitType,
      'noc_status': instance.nocStatus,
      'masked_name': instance.maskedName,
      'fuel_type': instance.fuelType,
      'permit_validity_from': instance.permitValidityFrom,
      'owner_name': instance.ownerName,
      'puc_number': instance.pucNumber,
      'owner_mobile_no': instance.ownerMobileNo,
      'blacklist_status': instance.blacklistStatus,
      'manufacturer': instance.manufacturer,
      'permit_issue_date': instance.permitIssueDate,
      'engine_number': instance.engineNumber,
      'chassis_number': instance.chassisNumber,
      'mv_tax_upto': instance.mvTaxUpto,
      'body_type': instance.bodyType,
      'unladden_weight': instance.unladdenWeight,
      'insurance_name': instance.insuranceName,
      'owner_serial_number': instance.ownerSerialNumber,
      'vehicle_category': instance.vehicleCategory,
      'noc_issue_date': instance.nocIssueDate,
      'npermit_no': instance.npermitNo,
      'cubic_capacity': instance.cubicCapacity,
      'norms_type': instance.normsType,
      'state': instance.state,
      'insurance_validity': instance.insuranceValidity,
      'financer': instance.financer,
      'wheelbase': instance.wheelbase,
    };
