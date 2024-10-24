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
      dedupeMatchList: (json['data'] as List<dynamic>)
          .map((e) => VehicleDedupeMatch.fromJson(e as Map<String, dynamic>))
          .toList(),
      mismatchDetails: (json['mismatchDetails'] as List<dynamic>?)
          ?.map((e) => MismatchDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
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
      contractStatus: json['CONTRACT_STATUS'] as String?,
      subStatusDesc: json['Sub_Status_Desc'] as String?,
      afcReceivable: json['AFC_RECEIVABLE'] as String?,
      chassisNo: json['CHSNO'] as String?,
      engineNo: json['ENGNO'] as String?,
      name: json['NAME'] as String?,
      regNo: json['REGNO'] as String?,
      maxAge: json['MAX_AGE'] as String?,
      hpaDate: json['HPA_DATE'] as String?,
      afcReceived: json['AFC_RECEIVED'] as String?,
      odAmount: json['OD_AMOUNT'] as String?,
      lossBooked: json['LOSS_BOOKED'] as String?,
      futureMonths: json['Number_of_Instalment_Pending'] as String?,
      maxPdp: json['MAX_DPD'] as String?,
      reportDate: json['reportDate'] as String?,
      contractNo: json['contractNo'] as String?,
      vehicleDedupeStatus: json['vehicleDedupeStatus'] as String?,
      hpaNum: json['HPA_NO'] as String?,
      assetName: json['MIS_GROUP_MM'] as String?,
      soh: json['SOH'] as String?,
      wSerialNo: json['WSERIAL_NO'] as String?,
    );

Map<String, dynamic> _$VehicleDedupeMatchToJson(VehicleDedupeMatch instance) =>
    <String, dynamic>{
      'CONTRACT_STATUS': instance.contractStatus,
      'Sub_Status_Desc': instance.subStatusDesc,
      'vehicleDedupeStatus': instance.vehicleDedupeStatus,
      'AFC_RECEIVABLE': instance.afcReceivable,
      'AFC_RECEIVED': instance.afcReceived,
      'REGNO': instance.regNo,
      'MAX_AGE': instance.maxAge,
      'HPA_DATE': instance.hpaDate,
      'CHSNO': instance.chassisNo,
      'ENGNO': instance.engineNo,
      'NAME': instance.name,
      'OD_AMOUNT': instance.odAmount,
      'LOSS_BOOKED': instance.lossBooked,
      'Number_of_Instalment_Pending': instance.futureMonths,
      'MAX_DPD': instance.maxPdp,
      'reportDate': instance.reportDate,
      'contractNo': instance.contractNo,
      'HPA_NO': instance.hpaNum,
      'MIS_GROUP_MM': instance.assetName,
      'SOH': instance.soh,
      'WSERIAL_NO': instance.wSerialNo,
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
