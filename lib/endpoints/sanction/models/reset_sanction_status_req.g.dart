// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_sanction_status_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetSanctionStatusReq _$ResetSanctionStatusReqFromJson(
        Map<String, dynamic> json) =>
    ResetSanctionStatusReq(
      applicationId: json['applicationId'] as String,
      customerId: json['customerId'] as String,
      customerType: json['customerType'] as String?,
    );

Map<String, dynamic> _$ResetSanctionStatusReqToJson(
    ResetSanctionStatusReq instance) {
  final val = <String, dynamic>{
    'applicationId': instance.applicationId,
    'customerId': instance.customerId,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('customerType', instance.customerType);
  return val;
}
