// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_meta_data_customer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentMetaDataCustomer _$DocumentMetaDataCustomerFromJson(
        Map<String, dynamic> json) =>
    DocumentMetaDataCustomer(
      leadId: json['leadId'] as String?,
      applicationID: json['applicationID'] as String?,
      customerId: json['customerId'] as String?,
    );

Map<String, dynamic> _$DocumentMetaDataCustomerToJson(
        DocumentMetaDataCustomer instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'applicationID': instance.applicationID,
      'customerId': instance.customerId,
    };
