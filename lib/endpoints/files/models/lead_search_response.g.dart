// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeadSearchResponse _$LeadSearchResponseFromJson(Map<String, dynamic> json) =>
    LeadSearchResponse(
      status: json['status'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => LeadSearchDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeadSearchResponseToJson(LeadSearchResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

LeadSearchDetails _$LeadSearchDetailsFromJson(Map<String, dynamic> json) =>
    LeadSearchDetails(
      leadId: json['leadId'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      branch: json['branch'] as String?,
      firstName: json['firstName'] as String? ?? "",
      lastName: json['lastName'] as String? ?? "",
      middleName: json['middleName'] as String? ?? "",
      constitution: json['constitution'] as String?,
      emailId: json['emailId'] as String?,
      userId: json['userId'] as String?,
      vertical: json['vertical'] as String?,
      leadStatus: json['leadStatus'] as String?,
      dealerCode: json['dealerCode'] as String?,
      assetCode: json['assetCode'] as String?,
      requestedLoanAmount: (json['requestedLoanAmount'] as num?)?.toInt(),
      applicationStatus: json['applicationStatus'] as String?,
      applicationCreatedOn: (json['applicationCreatedOn'] as num?)?.toInt(),
      fiIndicator: json['fiIndicator'] as bool?,
      customerId: json['customerId'] as String?,
      leadSource: json['leadSource'] as String?,
      createdAt: (json['createdAt'] as num?)?.toInt(),
      updatedAt: (json['updatedAt'] as num?)?.toInt(),
      coApplicants: (json['coApplicants'] as List<dynamic>?)
              ?.map((e) => CoApplicants.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      applicantId: json['applicantId'] as String?,
      applicationId: json['applicationId'] as String? ?? "",
      contractType: json['contractType'] as String? ?? "",
      guarantors: (json['guarantors'] as List<dynamic>?)
              ?.map((e) => CoApplicants.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      existingContractNo: json['existingContractNo'] as String?,
      contractCode: json['contractCode'] as String?,
      assigned: json['assigned'] as bool?,
      applicationState: json['applicationState'] as String?,
      pan: json['pan'] as String?,
    );

Map<String, dynamic> _$LeadSearchDetailsToJson(LeadSearchDetails instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'mobileNumber': instance.mobileNumber,
      'constitution': instance.constitution,
      'emailId': instance.emailId,
      'userId': instance.userId,
      'applicantId': instance.applicantId,
      'vertical': instance.vertical,
      'branch': instance.branch,
      'leadStatus': instance.leadStatus,
      'dealerCode': instance.dealerCode,
      'assetCode': instance.assetCode,
      'requestedLoanAmount': instance.requestedLoanAmount,
      'applicationId': instance.applicationId,
      'applicationStatus': instance.applicationStatus,
      'applicationCreatedOn': instance.applicationCreatedOn,
      'fiIndicator': instance.fiIndicator,
      'customerId': instance.customerId,
      'leadSource': instance.leadSource,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'coApplicants': instance.coApplicants,
      'guarantors': instance.guarantors,
      'contractType': instance.contractType,
      'existingContractNo': instance.existingContractNo,
      'contractCode': instance.contractCode,
      'assigned': instance.assigned,
      'applicationState': instance.applicationState,
      'pan': instance.pan,
    };

CoApplicants _$CoApplicantsFromJson(Map<String, dynamic> json) => CoApplicants(
      mobileNumber: json['mobileNumber'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      applicantId: json['applicantId'] as String,
      middleName: json['middleName'] as String? ?? "",
    );

Map<String, dynamic> _$CoApplicantsToJson(CoApplicants instance) =>
    <String, dynamic>{
      'mobileNumber': instance.mobileNumber,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'applicantId': instance.applicantId,
    };

Guarantors _$GuarantorsFromJson(Map<String, dynamic> json) => Guarantors(
      mobileNumber: json['mobileNumber'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      applicantId: json['applicantId'] as String,
      middleName: json['middleName'] as String? ?? "",
    );

Map<String, dynamic> _$GuarantorsToJson(Guarantors instance) =>
    <String, dynamic>{
      'mobileNumber': instance.mobileNumber,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'applicantId': instance.applicantId,
    };
