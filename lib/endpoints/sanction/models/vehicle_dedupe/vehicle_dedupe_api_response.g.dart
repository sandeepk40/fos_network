// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_dedupe_api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDedupeApiResponse _$VehicleDedupeApiResponseFromJson(
        Map<String, dynamic> json) =>
    VehicleDedupeApiResponse(
      status: json['status'] as String,
      dataObj: json['data'] == null
          ? null
          : DedupeData.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VehicleDedupeApiResponseToJson(
        VehicleDedupeApiResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.dataObj,
      'errorResponse': instance.errorResponse,
    };

DedupeData _$DedupeDataFromJson(Map<String, dynamic> json) => DedupeData(
      dedupeMatchList: (json['data'] as List<dynamic>?)
              ?.map(
                  (e) => VehicleDedupeMatch.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      mismatchDetails: (json['mismatchDetails'] as List<dynamic>?)
              ?.map((e) => MismatchDetails.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      armsData: json['armsData'] == null
          ? null
          : ArmsData.fromJson(json['armsData'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DedupeDataToJson(DedupeData instance) =>
    <String, dynamic>{
      'data': instance.dedupeMatchList,
      'mismatchDetails': instance.mismatchDetails,
      'armsData': instance.armsData,
    };

VehicleDedupeMatch _$VehicleDedupeMatchFromJson(Map<String, dynamic> json) =>
    VehicleDedupeMatch(
      contractStatus: json['contractStatus'] as String?,
      subStatusDesc: json['subStatusDesc'] as String?,
      afcReceivable: json['afcReceivable'] as String?,
      chassisNo: json['chsNo'] as String?,
      engineNo: json['engNo'] as String?,
      name: json['name'] as String?,
      regNo: json['regNo'] as String?,
      maxAge: json['maxAge'] as String?,
      hpaDate: json['hpaDate'] as String?,
      afcReceived: json['afcReceived'] as String?,
      odAmount: json['odAmount'] as String?,
      lossBooked: json['lossBooked'] as String?,
      futureMonths: json['numberOfInstalmentPending'] as String?,
      maxPdp: json['maxDpd'] as String?,
      reportDate: json['reportdate'] as String?,
      contractNo: json['contractNumber'] as String?,
      vehicleDedupeStatus: json['vehicleDedupeStatus'] as String?,
      hpaNum: json['HPA_NO'] as String?,
      assetName: json['misGroupMm'] as String?,
      soh: json['soh'] as String?,
      wSerialNo: json['wserialNo'] as String?,
    );

Map<String, dynamic> _$VehicleDedupeMatchToJson(VehicleDedupeMatch instance) =>
    <String, dynamic>{
      'contractStatus': instance.contractStatus,
      'subStatusDesc': instance.subStatusDesc,
      'vehicleDedupeStatus': instance.vehicleDedupeStatus,
      'afcReceivable': instance.afcReceivable,
      'afcReceived': instance.afcReceived,
      'regNo': instance.regNo,
      'maxAge': instance.maxAge,
      'hpaDate': instance.hpaDate,
      'chsNo': instance.chassisNo,
      'engNo': instance.engineNo,
      'name': instance.name,
      'odAmount': instance.odAmount,
      'lossBooked': instance.lossBooked,
      'numberOfInstalmentPending': instance.futureMonths,
      'maxDpd': instance.maxPdp,
      'reportdate': instance.reportDate,
      'contractNumber': instance.contractNo,
      'HPA_NO': instance.hpaNum,
      'misGroupMm': instance.assetName,
      'soh': instance.soh,
      'wserialNo': instance.wSerialNo,
    };

MismatchDetails _$MismatchDetailsFromJson(Map<String, dynamic> json) =>
    MismatchDetails(
      engineNo: json['EngineNo'] == null
          ? null
          : EngineNo.fromJson(json['EngineNo'] as Map<String, dynamic>),
      chasisNo: json['ChasisNo'] == null
          ? null
          : EngineNo.fromJson(json['ChasisNo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MismatchDetailsToJson(MismatchDetails instance) =>
    <String, dynamic>{
      'EngineNo': instance.engineNo,
      'ChasisNo': instance.chasisNo,
    };

EngineNo _$EngineNoFromJson(Map<String, dynamic> json) => EngineNo(
      vahanRecord: json['VahanRecord'] as String?,
      internalRecord: json['internalRecord'] as String?,
    );

Map<String, dynamic> _$EngineNoToJson(EngineNo instance) => <String, dynamic>{
      'VahanRecord': instance.vahanRecord,
      'internalRecord': instance.internalRecord,
    };

ArmsData _$ArmsDataFromJson(Map<String, dynamic> json) => ArmsData(
      result: json['result'] == null
          ? null
          : ResultData.fromJson(json['result'] as Map<String, dynamic>),
      responseStatus: json['response_status'] as String?,
    );

Map<String, dynamic> _$ArmsDataToJson(ArmsData instance) => <String, dynamic>{
      'result': instance.result,
      'response_status': instance.responseStatus,
    };

ResultData _$ResultDataFromJson(Map<String, dynamic> json) => ResultData(
      disposalType: json['DisposalType'] as String?,
      disposalValue: json['DisposalValue'] as String?,
    );

Map<String, dynamic> _$ResultDataToJson(ResultData instance) =>
    <String, dynamic>{
      'DisposalType': instance.disposalType,
      'DisposalValue': instance.disposalValue,
    };
