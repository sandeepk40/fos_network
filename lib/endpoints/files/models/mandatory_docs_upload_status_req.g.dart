// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mandatory_docs_upload_status_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MandatoryDocsUploadStatusReq _$MandatoryDocsUploadStatusReqFromJson(
        Map<String, dynamic> json) =>
    MandatoryDocsUploadStatusReq(
      applicationId: json['applicationId'] as String,
      verticalCode: json['verticalCode'] as String?,
      contractType: json['contractType'] as String?,
      customerData: (json['customerData'] as List<dynamic>?)
          ?.map((e) => CustomerDetailsReq.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetSegment: json['assetSegment'] as String?,
    );

Map<String, dynamic> _$MandatoryDocsUploadStatusReqToJson(
        MandatoryDocsUploadStatusReq instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'verticalCode': instance.verticalCode,
      'contractType': instance.contractType,
      'assetSegment': instance.assetSegment,
      'customerData': instance.customerData,
    };

CustomerDetailsReq _$CustomerDetailsReqFromJson(Map<String, dynamic> json) =>
    CustomerDetailsReq(
      customerId: json['customerId'] as String?,
      applicantId: json['applicantId'] as String?,
      customerType: json['customerType'] as String?,
    );

Map<String, dynamic> _$CustomerDetailsReqToJson(CustomerDetailsReq instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'applicantId': instance.applicantId,
      'customerType': instance.customerType,
    };
