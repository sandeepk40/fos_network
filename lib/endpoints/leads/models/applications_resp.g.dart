// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'applications_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplicationsResp _$ApplicationsRespFromJson(Map<String, dynamic> json) =>
    ApplicationsResp(
      status: json['status'] as String?,
      lead: (json['data'] as List<dynamic>?)
          ?.map((e) => ApplicationsDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ApplicationsRespToJson(ApplicationsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.lead,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

ApplicationsDetails _$ApplicationsDetailsFromJson(Map<String, dynamic> json) =>
    ApplicationsDetails(
      leadId: json['leadId'] as String?,
      firstName: json['firstName'] as String?,
      middleName: json['middleName'] as String?,
      lastName: json['lastName'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      constitution: json['constitution'] as String?,
      email: json['emailId'] as String?,
      userid: json['userId'] as String?,
      applicantId: json['applicantId'] as String?,
      leadStatus: json['leadStatus'] as String?,
      dealerCode: json['dealerCode'] as String?,
      assetCode: json['assetCode'] as String?,
      requestedLoanAmount: (json['requestedLoanAmount'] as num?)?.toInt(),
      applicationId: json['applicationId'] as String?,
      applicationStatus: json['applicationStatus'] as String?,
      applicationState: json['applicationState'] as String?,
      applicationCreatedOn: (json['applicationCreatedOn'] as num?)?.toInt(),
      createdAt: (json['createdAt'] as num?)?.toInt(),
      updatedAt: (json['updatedAt'] as num?)?.toInt(),
      contractType: json['contractType'] as String?,
      existingContractNo: json['existingContractNo'] as String?,
      contractCode: json['contractCode'] as String?,
      vertical: json['vertical'] as String?,
      fiIndicator: json['fiIndicator'] as bool?,
      pan: json['pan'] as String?,
      leadSource: json['leadSource'] as String?,
      leadSubSourceCode: json['leadSubSourceCode'] as String?,
      branch: json['branch'] as String?,
    )
      ..parentVertical = json['parentVertical'] as String?
      ..assigned = json['assigned'] as bool?;

Map<String, dynamic> _$ApplicationsDetailsToJson(
        ApplicationsDetails instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'mobileNumber': instance.mobileNumber,
      'constitution': instance.constitution,
      'emailId': instance.email,
      'userId': instance.userid,
      'applicantId': instance.applicantId,
      'leadStatus': instance.leadStatus,
      'dealerCode': instance.dealerCode,
      'assetCode': instance.assetCode,
      'requestedLoanAmount': instance.requestedLoanAmount,
      'applicationId': instance.applicationId,
      'applicationStatus': instance.applicationStatus,
      'applicationState': instance.applicationState,
      'applicationCreatedOn': instance.applicationCreatedOn,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'contractType': instance.contractType,
      'existingContractNo': instance.existingContractNo,
      'contractCode': instance.contractCode,
      'vertical': instance.vertical,
      'parentVertical': instance.parentVertical,
      'fiIndicator': instance.fiIndicator,
      'pan': instance.pan,
      'leadSource': instance.leadSource,
      'leadSubSourceCode': instance.leadSubSourceCode,
      'branch': instance.branch,
      'assigned': instance.assigned,
    };
