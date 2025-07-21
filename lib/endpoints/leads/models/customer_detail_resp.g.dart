// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_detail_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerDetailsResp _$CustomerDetailsRespFromJson(Map<String, dynamic> json) =>
    CustomerDetailsResp(
      status: json['status'] as String,
      data: CustomerDetail.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomerDetailsRespToJson(
        CustomerDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

CustomerDetail _$CustomerDetailFromJson(Map<String, dynamic> json) =>
    CustomerDetail(
      customerId: json['customerId'] as String,
      addresses: (json['addresses'] as List<dynamic>?)
              ?.map((e) => Addresses.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isPoliticallyExposed: json['isPoliticallyExposed'] as String?,
      salutation: json['salutation'] as String?,
      firstName: json['firstName'] as String?,
      middleName: json['middleName'] as String?,
      fatherName: json['fatherName'] as String?,
      spouseName: json['spouseName'] as String?,
      lastName: json['lastName'] as String?,
      dob: json['dob'] as String?,
      gender: json['gender'] as String?,
      nationality: json['nationality'] as String?,
      alternateMobileNumber: json['alternateMobileNumber'] as String?,
      emailId: json['emailId'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      entityCode: json['entityCode'] as String?,
      customerType: json['customerType'] as String? ?? "",
      applicantId: json['applicantId'] as String?,
    );

Map<String, dynamic> _$CustomerDetailToJson(CustomerDetail instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'isPoliticallyExposed': instance.isPoliticallyExposed,
      'salutation': instance.salutation,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'fatherName': instance.fatherName,
      'spouseName': instance.spouseName,
      'lastName': instance.lastName,
      'dob': instance.dob,
      'gender': instance.gender,
      'nationality': instance.nationality,
      'alternateMobileNumber': instance.alternateMobileNumber,
      'emailId': instance.emailId,
      'mobileNumber': instance.mobileNumber,
      'entityCode': instance.entityCode,
      'addresses': instance.addresses,
      'customerType': instance.customerType,
      'applicantId': instance.applicantId,
    };

Addresses _$AddressesFromJson(Map<String, dynamic> json) => Addresses(
      json['addressId'] as String,
      (json['noOfMonthsInCurrentResidence'] as num?)?.toInt(),
      json['addressSameAsApplicant'] as bool?,
      json['cityCode'] as String?,
      json['talukCode'] as String?,
      json['districtCode'] as String?,
      json['stateCode'] as String?,
      addressType: json['addressType'] as String,
      addressLine1: json['addressLine1'] as String,
      addressLine2: json['addressLine2'] as String,
      pincode: json['pincode'] as String,
      addressLine3: json['addressLine3'] as String?,
      city: json['city'] as String,
      taluka: json['taluka'] as String,
      district: json['district'] as String,
      state: json['state'] as String,
      isAddressSameAsPrimary: json['isAddressSameAsPrimary'] as bool?,
      residenceOwnership: json['residenceOwnership'] as String?,
      addressProofType: json['addressProofType'] as String?,
      addressProofNumber: json['addressProofNumber'] as String?,
      cpvStatus: json['cpvStatus'] as String?,
      addressProofReferenceId: json['addressProofReferenceId'] as String?,
      noOfYearsInCurrentResidence:
          (json['noOfYearsInCurrentResidence'] as num?)?.toInt(),
      geoLocation: json['geoLocation'] as String?,
      isReassignEnabled: json['isReassignEnabled'] as bool?,
    );

Map<String, dynamic> _$AddressesToJson(Addresses instance) => <String, dynamic>{
      'addressId': instance.addressId,
      'addressType': instance.addressType,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'pincode': instance.pincode,
      'city': instance.city,
      'taluka': instance.taluka,
      'district': instance.district,
      'state': instance.state,
      'residenceOwnership': instance.residenceOwnership,
      'addressProofType': instance.addressProofType,
      'addressProofNumber': instance.addressProofNumber,
      'addressProofReferenceId': instance.addressProofReferenceId,
      'noOfYearsInCurrentResidence': instance.noOfYearsInCurrentResidence,
      'geoLocation': instance.geoLocation,
      'cpvStatus': instance.cpvStatus,
      'isAddressSameAsPrimary': instance.isAddressSameAsPrimary,
      'isReassignEnabled': instance.isReassignEnabled,
      'noOfMonthsInCurrentResidence': instance.noOfMonthsInCurrentResidence,
      'addressSameAsApplicant': instance.addressSameAsApplicant,
      'cityCode': instance.cityCode,
      'talukCode': instance.talukCode,
      'districtCode': instance.districtCode,
      'stateCode': instance.stateCode,
    };
