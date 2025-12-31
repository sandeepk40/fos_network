// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpv_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CPVData _$CPVDataFromJson(Map<String, dynamic> json) => CPVData(
      CPVDetails.fromJson(json['cpvDetails'] as Map<String, dynamic>),
      AddressDetails.fromJson(json['addressDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CPVDataToJson(CPVData instance) => <String, dynamic>{
      'cpvDetails': instance.cpvDetails,
      'addressDetails': instance.addressDetails,
    };

CPVDetails _$CPVDetailsFromJson(Map<String, dynamic> json) => CPVDetails(
      cpvId: json['cpvId'] as String?,
      name: json['name'] as String?,
      mobileNo: json['mobileNo'] as String?,
      addressType: json['addressType'] as String?,
      permanentAddress: json['permanentAddress'] as String?,
      workAddress: json['workAddress'] as String?,
      currentAddress: json['currentAddress'] as String?,
      cpvReference: (json['cpvReference'] as List<dynamic>)
          .map((e) => CPVReference.fromJson(e as Map<String, dynamic>))
          .toList(),
      cpvDocs: (json['cpvDocs'] as List<dynamic>)
          .map((e) => CPVDocs.fromJson(e as Map<String, dynamic>))
          .toList(),
      residenceOwnership: json['residenceOwnership'] as String?,
      residencyType: json['residencyType'] as String?,
      residentStability: json['residentStability'] as bool?,
      residenceStabilityDuration: json['residenceStabilityDuration'] as String?,
      working: json['working'] as bool?,
      subsidyReceipt: json['subsidyReceipt'] as bool?,
      pincode: json['pincode'] as String?,
      city: json['city'] as String?,
      taluka: json['taluka'] as String?,
      district: json['district'] as String?,
      state: json['state'] as String?,
      cpvOutcome: json['cpvOutcome'] as String?,
      fiRemarks: json['fiRemarks'] as String?,
      personMet: json['personMet'] as String?,
      relation: json['relation'] as String?,
      residenceLocationAccessibility:
          json['residenceLocationAccessibility'] as String?,
      residenceConstruction: json['residenceConstruction'] as String?,
      premisesAllowed: json['premisesAllowed'] as bool?,
      workLocationAccessibility: json['workLocationAccessibility'] as String?,
      geoCode: json['geoCode'] as String?,
      addressGeocode: json['addressGeocode'] as String?,
      distance: json['distance'] as String?,
      fiDoneBy: json['fiDoneBy'] as String?,
      dateOfFISubmission: json['dateOfFISubmission'] as String?,
      addressProofType: json['addressProofType'] as String?,
    );

Map<String, dynamic> _$CPVDetailsToJson(CPVDetails instance) =>
    <String, dynamic>{
      'cpvId': instance.cpvId,
      'name': instance.name,
      'mobileNo': instance.mobileNo,
      'addressType': instance.addressType,
      'permanentAddress': instance.permanentAddress,
      'workAddress': instance.workAddress,
      'currentAddress': instance.currentAddress,
      'cpvReference': instance.cpvReference,
      'cpvDocs': instance.cpvDocs,
      'residenceOwnership': instance.residenceOwnership,
      'residencyType': instance.residencyType,
      'residentStability': instance.residentStability,
      'residenceStabilityDuration': instance.residenceStabilityDuration,
      'fiDoneBy': instance.fiDoneBy,
      'dateOfFISubmission': instance.dateOfFISubmission,
      'addressProofType': instance.addressProofType,
      'working': instance.working,
      'subsidyReceipt': instance.subsidyReceipt,
      'pincode': instance.pincode,
      'city': instance.city,
      'taluka': instance.taluka,
      'district': instance.district,
      'state': instance.state,
      'cpvOutcome': instance.cpvOutcome,
      'fiRemarks': instance.fiRemarks,
      'personMet': instance.personMet,
      'relation': instance.relation,
      'residenceLocationAccessibility': instance.residenceLocationAccessibility,
      'residenceConstruction': instance.residenceConstruction,
      'premisesAllowed': instance.premisesAllowed,
      'workLocationAccessibility': instance.workLocationAccessibility,
      'geoCode': instance.geoCode,
      'addressGeocode': instance.addressGeocode,
      'distance': instance.distance,
    };

AddressDetails _$AddressDetailsFromJson(Map<String, dynamic> json) =>
    AddressDetails(
      json['geoLocation'] as String?,
    );

Map<String, dynamic> _$AddressDetailsToJson(AddressDetails instance) =>
    <String, dynamic>{
      'geoLocation': instance.geoCode,
    };

CPVReference _$CPVReferenceFromJson(Map<String, dynamic> json) => CPVReference(
      referenceDetails: json['referenceDetails'] as String?,
      referenceName: json['referenceName'] as String?,
      referenceMobileNumber: json['referenceMobileNumber'] as String?,
      relationship: json['relationship'] as String?,
    );

Map<String, dynamic> _$CPVReferenceToJson(CPVReference instance) =>
    <String, dynamic>{
      'referenceDetails': instance.referenceDetails,
      'referenceName': instance.referenceName,
      'referenceMobileNumber': instance.referenceMobileNumber,
      'relationship': instance.relationship,
    };

CPVDocs _$CPVDocsFromJson(Map<String, dynamic> json) => CPVDocs(
      documentName: json['documentName'] as String?,
      documentTitle: json['documentTitle'] as String?,
      docId: json['docId'] as String?,
      gcpId: json['gcpId'] as String?,
      dmsId: json['dmsId'] as String?,
    );

Map<String, dynamic> _$CPVDocsToJson(CPVDocs instance) => <String, dynamic>{
      'documentName': instance.documentName,
      'documentTitle': instance.documentTitle,
      'docId': instance.docId,
      'gcpId': instance.gcpId,
      'dmsId': instance.dmsId,
    };
