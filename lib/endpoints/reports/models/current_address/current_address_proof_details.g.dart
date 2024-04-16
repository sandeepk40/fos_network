// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_address_proof_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentAddressProofDetails _$CurrentAddressProofDetailsFromJson(
        Map<String, dynamic> json) =>
    CurrentAddressProofDetails(
      docType: json['doc_type'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      dlStatus: json['dl_status'] as String?,
      dob: json['dob'] as String?,
      idNumber: json['id_number'] as String?,
      rlnName: json['rln_name'] as String?,
      name: json['name'] as String?,
      gender: json['gender'] as String?,
      address: json['address'] as String?,
      state: json['state'] as String?,
      district: json['district'] as String?,
      houseNo: json['house_no'] as String?,
      nameOnCard: json['name_on_card'] as String?,
      nTValidityTo: json['nt_validity_to'] as String?,
      tValidityTo: json['t_validity_to'] as String?,
      dateOfIssue: json['date_of_issue'] as String?,
      relativesName: json['relatives_name'] as String?,
      cov: (json['COV'] as List<dynamic>?)?.map((e) => e as String).toList(),
      fileNumber: json['file_number'] as String?,
      passportStatus: json['passport_status'] as String?,
      applicationDate: json['application_date'] as String?,
      surname: json['surname'] as String?,
    );

Map<String, dynamic> _$CurrentAddressProofDetailsToJson(
        CurrentAddressProofDetails instance) =>
    <String, dynamic>{
      'doc_type': instance.docType,
      'id_number': instance.idNumber,
      'dl_status': instance.dlStatus,
      'dob': instance.dob,
      'date_of_issue': instance.dateOfIssue,
      'name': instance.name,
      'gender': instance.gender,
      'address': instance.address,
      'relatives_name': instance.relativesName,
      't_validity_to': instance.tValidityTo,
      'nt_validity_to': instance.nTValidityTo,
      'COV': instance.cov,
      'name_on_card': instance.nameOnCard,
      'date_of_birth': instance.dateOfBirth,
      'house_no': instance.houseNo,
      'district': instance.district,
      'state': instance.state,
      'rln_name': instance.rlnName,
      'surname': instance.surname,
      'application_date': instance.applicationDate,
      'passport_status': instance.passportStatus,
      'file_number': instance.fileNumber,
    };
