// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DealerMasterModel _$DealerMasterModelFromJson(Map<String, dynamic> json) =>
    DealerMasterModel(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => DealerMaster.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextPage: json['nextPage'] as String,
    );

Map<String, dynamic> _$DealerMasterModelToJson(DealerMasterModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'nextPage': instance.nextPage,
    };

DealerMaster _$DealerMasterFromJson(Map<String, dynamic> json) => DealerMaster(
      name: json['dealerName'] as String,
      code: json['dealerCode'] as String,
      location: json['branchName'] as String,
    );

Map<String, dynamic> _$DealerMasterToJson(DealerMaster instance) =>
    <String, dynamic>{
      'dealerName': instance.name,
      'dealerCode': instance.code,
      'branchName': instance.location,
    };

AssetMasterModel _$AssetMasterModelFromJson(Map<String, dynamic> json) =>
    AssetMasterModel(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => AssetMaster.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextPage: json['nextPage'] as String,
    );

Map<String, dynamic> _$AssetMasterModelToJson(AssetMasterModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'nextPage': instance.nextPage,
    };

AssetMaster _$AssetMasterFromJson(Map<String, dynamic> json) => AssetMaster(
      name: json['name'] as String,
      code: json['code'] as String,
      cost: (json['cost'] as num).toDouble(),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$AssetMasterToJson(AssetMaster instance) =>
    <String, dynamic>{
      'name': instance.name,
      'code': instance.code,
      'cost': instance.cost,
      'isActive': instance.isActive,
    };

ZipcodeMaster _$ZipcodeMasterFromJson(Map<String, dynamic> json) =>
    ZipcodeMaster(
      placename: json['placename'] as String,
      zipcode: (json['zipcode'] as num).toInt(),
      city: (json['city'] as num).toInt(),
      state: (json['state'] as num).toInt(),
    );

Map<String, dynamic> _$ZipcodeMasterToJson(ZipcodeMaster instance) =>
    <String, dynamic>{
      'placename': instance.placename,
      'zipcode': instance.zipcode,
      'city': instance.city,
      'state': instance.state,
    };

DistrictMaster _$DistrictMasterFromJson(Map<String, dynamic> json) =>
    DistrictMaster(
      abbreviation: json['abbreviation'] as String,
      code: (json['code'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$DistrictMasterToJson(DistrictMaster instance) =>
    <String, dynamic>{
      'abbreviation': instance.abbreviation,
      'code': instance.code,
      'name': instance.name,
    };
