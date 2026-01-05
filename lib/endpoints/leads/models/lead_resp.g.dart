// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeadResp _$LeadRespFromJson(Map<String, dynamic> json) => LeadResp(
      status: json['status'] as String,
      lead: LeadDetails.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeadRespToJson(LeadResp instance) => <String, dynamic>{
      'status': instance.status,
      'data': instance.lead,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

LeadDetails _$LeadDetailsFromJson(Map<String, dynamic> json) => LeadDetails(
      leadId: json['leadId'] as String,
      sapCode: json['sapCode'] as String,
      mobileNumber: json['mobileNumber'] as String,
      isEccDataChanged: json['isEccDataChanged'] as bool? ?? false,
      branch: json['branch'] as String?,
      firstName: json['firstName'] as String? ?? "",
      lastName: json['lastName'] as String? ?? "",
      middleName: json['middleName'] as String? ?? "",
      createdAt: (json['createdAt'] as num).toInt(),
      updatedAt: (json['updatedAt'] as num).toInt(),
      caseHistoryPath: json['caseHistoryPath'] as String?,
      headerCard:
          LeadHeaderCard.fromJson(json['header'] as Map<String, dynamic>),
      stages: (json['stages'] as List<dynamic>)
          .map((e) => LeadPrimaryStages.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentApplicationStatus:
          json['currentApplicationStatus'] as String? ?? "",
      applicationState: json['applicationState'] as String? ?? "",
      isEditApplicationEnable: json['isEditApplication'] as bool? ?? true,
      isCoAppAndGuarEditable: json['isCoappAndGuarEditable'] as bool? ?? true,
      coApplicants: (json['coApplicants'] as List<dynamic>?)
              ?.map((e) => CoApplicants.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      customerUUID: json['customerUUID'] as String? ?? "",
      applicantId: json['applicantId'] as String,
      applicationId: json['applicationId'] as String? ?? "",
      guarantors: (json['guarantors'] as List<dynamic>?)
              ?.map((e) => CoApplicants.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      enableCaseOnHold: json['enableCaseOnHold'] as bool?,
      enableCustomerNotEligible: json['enableCustomerNotEligible'] as bool?,
      enableCustomerNotEligibleForBRE1:
          json['enableCustomerNotEligibleForBRE1'] as bool?,
      dealerCode: json['dealerCode'] as String?,
      brokerCode: json['brokerCode'] as String?,
      assetCode: json['assetCode'] as String?,
      assetSegment: json['assetSegment'] as String?,
      dealerLocationCode: json['dealerLocationCode'] as String?,
      caseOnHoldReasons: (json['caseOnHoldReasons'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      customerNotEligibleReasons:
          (json['customerNotEligibleReasons'] as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              const [],
      achandForm60Allowed: json['achandForm60Allowed'] as bool? ?? false,
      achallowed: json['achallowed'] as bool? ?? false,
      currentApplicationState: json['currentApplicationState'] as String?,
      currentApplicationAction: json['currentApplicationAction'] as String?,
      parentContractNumber: json['parentContractNumber'] as String?,
      parentContractStatus: json['parentContractStatus'] as String?,
    )..nudgeHeader = (json['nudgeHeader'] as List<dynamic>?)
        ?.map((e) => NudgeHeader.fromJson(e as Map<String, dynamic>))
        .toList();

Map<String, dynamic> _$LeadDetailsToJson(LeadDetails instance) =>
    <String, dynamic>{
      'leadId': instance.leadId,
      'sapCode': instance.sapCode,
      'mobileNumber': instance.mobileNumber,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'isEccDataChanged': instance.isEccDataChanged,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'header': instance.headerCard,
      'stages': instance.stages,
      'customerUUID': instance.customerUUID,
      'branch': instance.branch,
      'applicationId': instance.applicationId,
      'applicantId': instance.applicantId,
      'caseHistoryPath': instance.caseHistoryPath,
      'currentApplicationStatus': instance.currentApplicationStatus,
      'applicationState': instance.applicationState,
      'coApplicants': instance.coApplicants,
      'guarantors': instance.guarantors,
      'nudgeHeader': instance.nudgeHeader,
      'isCoappAndGuarEditable': instance.isCoAppAndGuarEditable,
      'isEditApplication': instance.isEditApplicationEnable,
      'enableCaseOnHold': instance.enableCaseOnHold,
      'enableCustomerNotEligible': instance.enableCustomerNotEligible,
      'enableCustomerNotEligibleForBRE1':
          instance.enableCustomerNotEligibleForBRE1,
      'dealerCode': instance.dealerCode,
      'brokerCode': instance.brokerCode,
      'dealerLocationCode': instance.dealerLocationCode,
      'caseOnHoldReasons': instance.caseOnHoldReasons,
      'customerNotEligibleReasons': instance.customerNotEligibleReasons,
      'achandForm60Allowed': instance.achandForm60Allowed,
      'assetCode': instance.assetCode,
      'assetSegment': instance.assetSegment,
      'achallowed': instance.achallowed,
      'currentApplicationState': instance.currentApplicationState,
      'currentApplicationAction': instance.currentApplicationAction,
      'parentContractStatus': instance.parentContractStatus,
      'parentContractNumber': instance.parentContractNumber,
    };

LeadHeaderCard _$LeadHeaderCardFromJson(Map<String, dynamic> json) =>
    LeadHeaderCard(
      fullName: json['fullName'] as String,
      mobileNumber: json['mobileNumber'] as String,
      leadId: json['leadId'] as String,
      androidTellUri: json['androidTellUri'] as String,
      iOSTellUri: json['iosTellUri'] as String,
      whatsAppUri: json['whatsAppUri'] as String,
    );

Map<String, dynamic> _$LeadHeaderCardToJson(LeadHeaderCard instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'mobileNumber': instance.mobileNumber,
      'leadId': instance.leadId,
      'androidTellUri': instance.androidTellUri,
      'iosTellUri': instance.iOSTellUri,
      'whatsAppUri': instance.whatsAppUri,
    };

LeadPrimaryDetails _$LeadPrimaryDetailsFromJson(Map<String, dynamic> json) =>
    LeadPrimaryDetails(
      stages: (json['stages'] as List<dynamic>)
          .map((e) => LeadPrimaryStages.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeadPrimaryDetailsToJson(LeadPrimaryDetails instance) =>
    <String, dynamic>{
      'stages': instance.stages,
    };

SecondaryApplicant _$SecondaryApplicantFromJson(Map<String, dynamic> json) =>
    SecondaryApplicant(
      coApplicants: (json['coApplicants'] as List<dynamic>)
          .map((e) => CoApplicants.fromJson(e as Map<String, dynamic>))
          .toList(),
      guarantors: (json['guarantors'] as List<dynamic>?)
              ?.map((e) => CoApplicants.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SecondaryApplicantToJson(SecondaryApplicant instance) =>
    <String, dynamic>{
      'coApplicants': instance.coApplicants,
      'guarantors': instance.guarantors,
    };

CoApplicants _$CoApplicantsFromJson(Map<String, dynamic> json) => CoApplicants(
      mobileNumber: json['mobileNumber'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      applicantId: json['applicantId'] as String,
      middleName: json['middleName'] as String? ?? "",
      customerId: json['customerId'] as String? ?? "",
      age: (json['age'] as num?)?.toInt(),
      isRepayer: json['repayer'] as bool?,
      isCpvNegative: json['isCpvNegative'] as bool?,
      form60Checked: json['form60Checked'] as bool?,
    );

Map<String, dynamic> _$CoApplicantsToJson(CoApplicants instance) =>
    <String, dynamic>{
      'mobileNumber': instance.mobileNumber,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'applicantId': instance.applicantId,
      'customerId': instance.customerId,
      'repayer': instance.isRepayer,
      'age': instance.age,
      'isCpvNegative': instance.isCpvNegative,
      'form60Checked': instance.form60Checked,
    };

NudgeHeader _$NudgeHeaderFromJson(Map<String, dynamic> json) => NudgeHeader(
      json['label'] as String?,
      json['date'] as String?,
      json['path'] as String?,
      json['jsonKey'] as String,
      json['stage'] as String?,
      json['cpvNudgeAddress'] == null
          ? null
          : CpvNudgeAddress.fromJson(
              json['cpvNudgeAddress'] as Map<String, dynamic>),
      json['customerId'] as String?,
      json['customerType'] as String?,
      isCpvNegative: json['isCpvNegative'] as bool?,
    );

Map<String, dynamic> _$NudgeHeaderToJson(NudgeHeader instance) =>
    <String, dynamic>{
      'label': instance.label,
      'date': instance.date,
      'path': instance.path,
      'jsonKey': instance.jsonKey,
      'stage': instance.stage,
      'customerId': instance.customerId,
      'isCpvNegative': instance.isCpvNegative,
      'customerType': instance.customerType,
      'cpvNudgeAddress': instance.cpvNudgeAddress,
    };

CpvNudgeAddress _$CpvNudgeAddressFromJson(Map<String, dynamic> json) =>
    CpvNudgeAddress(
      addressId: json['addressId'] as String?,
      addressType: json['addressType'] as String?,
      isMandatory: json['isMandatory'] as String?,
      cpvOutcome: json['cpvOutcome'] as String?,
      assignerName: json['assignerName'] as String?,
      assignerContact: json['assignerContact'] as String?,
      assigneeName: json['assigneeName'] as String?,
      assigneeContact: json['assigneeContact'] as String?,
      assignedTo: json['assignedTo'] as String?,
      assignerUserId: json['assignerUserId'] as String?,
      assignerRemarks: json['assignerRemarks'] as String?,
      updatedAt: json['updatedAt'] as String?,
      customerType: json['customerType'] as String?,
      cpvStatus: json['cpvStatus'] as String?,
      reAssignEnabled: json['reAssignEnabled'] as bool?,
      cpvID: json['cpvID'] as String?,
      cpvAddressResponse: json['cpvAddressResponse'] == null
          ? null
          : CpvAddressResponse.fromJson(
              json['cpvAddressResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CpvNudgeAddressToJson(CpvNudgeAddress instance) =>
    <String, dynamic>{
      'addressId': instance.addressId,
      'addressType': instance.addressType,
      'isMandatory': instance.isMandatory,
      'cpvOutcome': instance.cpvOutcome,
      'assignerName': instance.assignerName,
      'assignerContact': instance.assignerContact,
      'assigneeName': instance.assigneeName,
      'assigneeContact': instance.assigneeContact,
      'assignedTo': instance.assignedTo,
      'assignerUserId': instance.assignerUserId,
      'assignerRemarks': instance.assignerRemarks,
      'updatedAt': instance.updatedAt,
      'customerType': instance.customerType,
      'cpvStatus': instance.cpvStatus,
      'reAssignEnabled': instance.reAssignEnabled,
      'cpvID': instance.cpvID,
      'cpvAddressResponse': instance.cpvAddressResponse,
    };

CpvAddressResponse _$CpvAddressResponseFromJson(Map<String, dynamic> json) =>
    CpvAddressResponse(
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      addressLine3: json['addressLine3'] as String?,
      pincode: json['pincode'] as String?,
      city: json['city'] as String?,
      taluk: json['taluk'] as String?,
      district: json['district'] as String?,
      state: json['state'] as String?,
    );

Map<String, dynamic> _$CpvAddressResponseToJson(CpvAddressResponse instance) =>
    <String, dynamic>{
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'pincode': instance.pincode,
      'city': instance.city,
      'taluk': instance.taluk,
      'district': instance.district,
      'state': instance.state,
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

LeadPrimaryStages _$LeadPrimaryStagesFromJson(Map<String, dynamic> json) =>
    LeadPrimaryStages(
      title: json['title'] as String,
      subTitle: json['subTitle'] as String,
      stepperSubTitle: json['stepperSubTitle'] as String,
      iconTemplate: json['iconTemplate'] as String,
      status: json['status'] as String,
      subStages: (json['subStages'] as List<dynamic>)
          .map((e) => LeadSubStages.fromJson(e as Map<String, dynamic>))
          .toList(),
      redirectToDocUploadPage:
          json['redirectToDocUploadPage'] as bool? ?? false,
      disbursement: json['disbursement'] == null
          ? null
          : Disbursement.fromJson(json['disbursement'] as Map<String, dynamic>),
      path: json['path'] as String? ?? "",
      offerCardStages: json['offerCardStage'] == null
          ? null
          : LeadOfferCards.fromJson(
              json['offerCardStage'] as Map<String, dynamic>),
      noOfferData: json['noOfferData'] == null
          ? null
          : NoOfferData.fromJson(json['noOfferData'] as Map<String, dynamic>),
      doIssuance: json['doIssuance'] == null
          ? null
          : DoIssuance.fromJson(json['doIssuance'] as Map<String, dynamic>),
      enableRepaymentSchedule: json['enableRepaymentSchedule'] as bool?,
      enablePayoutDetail: json['enablePayoutDetail'] as bool?,
      assetCategory: json['assetCategory'] as String?,
      enableAddIncomeDetails: json['enableAddIncomeDetails'] as bool?,
      enableAddCoApplicant: json['enableAddCoApplicant'] as bool?,
      enableCaseOnHold: json['enableCaseOnHold'] as bool?,
      enableCustomerNotEligible: json['enableCustomerNotEligible'] as bool?,
      enableCustomerNotEligibleForBRE1:
          json['enableCustomerNotEligibleForBRE1'] as bool?,
      caseOnHoldReasons: (json['caseOnHoldReasons'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      customerNotEligibleReasons:
          (json['customerNotEligibleReasons'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
    )..breStatus = json['breStatus'] == null
        ? null
        : BreStatus.fromJson(json['breStatus'] as Map<String, dynamic>);

Map<String, dynamic> _$LeadPrimaryStagesToJson(LeadPrimaryStages instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subTitle': instance.subTitle,
      'redirectToDocUploadPage': instance.redirectToDocUploadPage,
      'stepperSubTitle': instance.stepperSubTitle,
      'iconTemplate': instance.iconTemplate,
      'status': instance.status,
      'disbursement': instance.disbursement,
      'subStages': instance.subStages,
      'offerCardStage': instance.offerCardStages,
      'noOfferData': instance.noOfferData,
      'breStatus': instance.breStatus,
      'path': instance.path,
      'doIssuance': instance.doIssuance,
      'enableRepaymentSchedule': instance.enableRepaymentSchedule,
      'enablePayoutDetail': instance.enablePayoutDetail,
      'assetCategory': instance.assetCategory,
      'enableAddIncomeDetails': instance.enableAddIncomeDetails,
      'enableAddCoApplicant': instance.enableAddCoApplicant,
      'enableCaseOnHold': instance.enableCaseOnHold,
      'enableCustomerNotEligible': instance.enableCustomerNotEligible,
      'enableCustomerNotEligibleForBRE1':
          instance.enableCustomerNotEligibleForBRE1,
      'caseOnHoldReasons': instance.caseOnHoldReasons,
      'customerNotEligibleReasons': instance.customerNotEligibleReasons,
    };

Disbursement _$DisbursementFromJson(Map<String, dynamic> json) => Disbursement(
      disbursementStatus: json['disbursementStatus'] as String? ?? "",
      generationStatus: json['generationStatus'] as String? ?? "",
      estampStatus: json['estampStatus'] as String? ?? "",
      documents: (json['documents'] as List<dynamic>?)
              ?.map((e) => DocumentCard.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      errorMessage: json['errorMessage'] as String? ?? "",
    );

Map<String, dynamic> _$DisbursementToJson(Disbursement instance) =>
    <String, dynamic>{
      'generationStatus': instance.generationStatus,
      'estampStatus': instance.estampStatus,
      'disbursementStatus': instance.disbursementStatus,
      'documents': instance.documents,
      'errorMessage': instance.errorMessage,
    };

DoIssuance _$DoIssuanceFromJson(Map<String, dynamic> json) => DoIssuance(
      fieldsList: (json['fieldsList'] as List<dynamic>?)
              ?.map((e) => FieldsList.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DoIssuanceToJson(DoIssuance instance) =>
    <String, dynamic>{
      'fieldsList': instance.fieldsList,
    };

FieldsList _$FieldsListFromJson(Map<String, dynamic> json) => FieldsList(
      title: json['title'] as String? ?? "",
      templateType: json['templateType'] as String,
      subTitle: json['subTitle'] as String? ?? "",
      selectedIndex: (json['selectedIndex'] as num?)?.toInt() ?? 0,
      isDealerTaEnabled: json['isDealerTaEnabled'] as bool? ?? false,
      isEnabled: json['isEnabled'] as bool? ?? false,
      optionsList: (json['optionsList'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      comment: json['comment'] as String? ?? "",
      errorCode: json['errorCode'] as String? ?? "",
      errorMessage: json['errorMessage'] as String? ?? "",
    );

Map<String, dynamic> _$FieldsListToJson(FieldsList instance) =>
    <String, dynamic>{
      'title': instance.title,
      'templateType': instance.templateType,
      'subTitle': instance.subTitle,
      'selectedIndex': instance.selectedIndex,
      'isDealerTaEnabled': instance.isDealerTaEnabled,
      'isEnabled': instance.isEnabled,
      'optionsList': instance.optionsList,
      'comment': instance.comment,
      'errorCode': instance.errorCode,
      'errorMessage': instance.errorMessage,
    };

DocumentCard _$DocumentCardFromJson(Map<String, dynamic> json) => DocumentCard(
      title: json['title'] as String? ?? "",
      templateType: json['templateType'] as String,
      bankDetailId: json['bankDetailId'] as String? ?? "",
      selectedOption: json['selectedOption'] as String? ?? "",
      customerId: json['customerId'] as String? ?? "",
      documentURL: json['documentURL'] as String? ?? "",
      mandatory: json['mandatory'] as bool? ?? false,
      status: json['status'] as String? ?? "",
      bankAccounts: (json['bankAccounts'] as List<dynamic>?)
              ?.map(
                  (e) => BankAccountDetails.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      mandateList: (json['mandate'] as List<dynamic>?)
              ?.map((e) => MandateDetails.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      templateOption: (json['templateOption'] as List<dynamic>?)
              ?.map((e) => TemplateOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      selectedIndex: (json['selectedIndex'] as num?)?.toInt() ?? 0,
      isEnabled: json['isEnabled'] as bool? ?? true,
      isBiometricEnabled: json['isBiometricEnabled'] as bool? ?? false,
      optionLinksText: (json['optionLinksText'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      optionsLinksStatus: (json['optionsLinksStatus'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      optionsList: (json['optionsList'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DocumentCardToJson(DocumentCard instance) =>
    <String, dynamic>{
      'title': instance.title,
      'templateType': instance.templateType,
      'bankAccounts': instance.bankAccounts,
      'selectedOption': instance.selectedOption,
      'selectedIndex': instance.selectedIndex,
      'isEnabled': instance.isEnabled,
      'optionLinksText': instance.optionLinksText,
      'optionsLinksStatus': instance.optionsLinksStatus,
      'optionsList': instance.optionsList,
      'bankDetailId': instance.bankDetailId,
      'customerId': instance.customerId,
      'mandate': instance.mandateList,
      'documentURL': instance.documentURL,
      'mandatory': instance.mandatory,
      'status': instance.status,
      'isBiometricEnabled': instance.isBiometricEnabled,
      'templateOption': instance.templateOption,
    };

MandateDetails _$MandateDetailsFromJson(Map<String, dynamic> json) =>
    MandateDetails(
      title: json['title'] as String,
      templateType: json['templateType'] as String,
      subOptions: (json['subOptions'] as List<dynamic>?)
              ?.map((e) => SubOptions.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isEditable: json['isEditable'] as bool? ?? false,
      isMandatory: json['isMandatory'] as bool? ?? false,
      value: json['value'] as String? ?? "",
      minValue: json['minValue'] as String? ?? "",
      maxValue: json['maxValue'] as String? ?? "",
      tiles: (json['tiles'] as List<dynamic>?)
              ?.map((e) => TileDetails.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      documentURL: json['documentURL'] as String? ?? "",
      jsonKey: json['jsonKey'] as String? ?? "",
      documentId: json['documentId'] as String?,
      isCPCSentback: json['isCPCSentback'] as bool? ?? false,
    );

Map<String, dynamic> _$MandateDetailsToJson(MandateDetails instance) =>
    <String, dynamic>{
      'title': instance.title,
      'templateType': instance.templateType,
      'tiles': instance.tiles,
      'documentURL': instance.documentURL,
      'documentId': instance.documentId,
      'isCPCSentback': instance.isCPCSentback,
      'subOptions': instance.subOptions,
      'isEditable': instance.isEditable,
      'isMandatory': instance.isMandatory,
      'value': instance.value,
      'minValue': instance.minValue,
      'maxValue': instance.maxValue,
      'jsonKey': instance.jsonKey,
    };

TileDetails _$TileDetailsFromJson(Map<String, dynamic> json) => TileDetails(
      title: json['title'] as String,
      templateType: json['templateType'] as String,
      subOptions: (json['subOptions'] as List<dynamic>?)
              ?.map((e) => SubOptions.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      documentURL: json['documentURL'] as String? ?? "",
      subtitle: json['subTitle'] as String? ?? "",
      documentType: json['documentType'] as String? ?? "",
      documentFormat: json['documentFormat'] as String? ?? "",
      documentId: json['documentId'] as String? ?? "",
      isCPCSentback: json['isCPCSentback'] as bool? ?? false,
    );

Map<String, dynamic> _$TileDetailsToJson(TileDetails instance) =>
    <String, dynamic>{
      'title': instance.title,
      'templateType': instance.templateType,
      'subOptions': instance.subOptions,
      'documentURL': instance.documentURL,
      'subTitle': instance.subtitle,
      'documentType': instance.documentType,
      'documentFormat': instance.documentFormat,
      'documentId': instance.documentId,
      'isCPCSentback': instance.isCPCSentback,
    };

SubOptions _$SubOptionsFromJson(Map<String, dynamic> json) => SubOptions(
      title: json['title'] as String,
      isEnabled: json['isEnabled'] as bool,
      status: json['status'] as String?,
      errorMessage: json['errorMessage'] as String?,
      isResendLink: json['isResendLink'] as bool?,
    );

Map<String, dynamic> _$SubOptionsToJson(SubOptions instance) =>
    <String, dynamic>{
      'title': instance.title,
      'isEnabled': instance.isEnabled,
      'status': instance.status,
      'isResendLink': instance.isResendLink,
      'errorMessage': instance.errorMessage,
    };

BankAccountDetails _$BankAccountDetailsFromJson(Map<String, dynamic> json) =>
    BankAccountDetails(
      accountHolderName: json['accountHolderName'] as String,
      bankName: json['bankName'] as String,
      accountNumber: json['accountNumber'] as String,
      customerId: json['customerId'] as String,
      bankDetailId: json['bankDetailId'] as String,
      customerType: json['customerType'] as String,
      isApplicantDefault: json['isApplicantDefault'] as bool,
    );

Map<String, dynamic> _$BankAccountDetailsToJson(BankAccountDetails instance) =>
    <String, dynamic>{
      'accountHolderName': instance.accountHolderName,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
      'customerId': instance.customerId,
      'bankDetailId': instance.bankDetailId,
      'customerType': instance.customerType,
      'isApplicantDefault': instance.isApplicantDefault,
    };

TemplateOption _$TemplateOptionFromJson(Map<String, dynamic> json) =>
    TemplateOption(
      type: json['type'] as String,
    );

Map<String, dynamic> _$TemplateOptionToJson(TemplateOption instance) =>
    <String, dynamic>{
      'type': instance.type,
    };

LeadOfferCards _$LeadOfferCardsFromJson(Map<String, dynamic> json) =>
    LeadOfferCards(
      cardTemplate: json['cardTemplate'] as String,
      jsonKey: json['jsonKey'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => OfferData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeadOfferCardsToJson(LeadOfferCards instance) =>
    <String, dynamic>{
      'cardTemplate': instance.cardTemplate,
      'jsonKey': instance.jsonKey,
      'data': instance.data,
    };

OfferData _$OfferDataFromJson(Map<String, dynamic> json) => OfferData(
      amountSanctioned: (json['amountSanctioned'] as num).toDouble(),
      availUpto: (json['availUpto'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      tenure: (json['tenure'] as num).toInt(),
      maximumTenure: (json['maximumTenure'] as num?)?.toInt() ?? 0,
      noOfCoApplicants: (json['noOfCoApp'] as num?)?.toInt() ?? 0,
      maxNoOfCoApplicants: (json['maxNoOfCoApp'] as num?)?.toInt() ?? 0,
      ltv: (json['ltv'] as num).toDouble(),
      instalment: (json['instalment'] as num).toDouble(),
      isSelected: json['isSelected'] as bool?,
      repaymentFrequency: json['repaymentFrequency'] as String? ?? '',
      dealerSubvention: json['dealerSubvention'] as String? ?? '',
      creditDays: json['creditDays'] as String? ?? '',
      customerAir: json['customerAIR'] as String?,
      processingFee: (json['processingFee'] as num?)?.toDouble() ?? -1.0,
      agreementValue: (json['agreementValue'] as num?)?.toDouble(),
      schemeName: json['schemeName'] as String?,
      documentationCharges:
          (json['documentationCharges'] as num?)?.toDouble() ?? -1.0,
      serviceCharge: (json['serviceCharges'] as num?)?.toDouble() ?? -1.0,
      cashHandlingCharges:
          (json['cashHandlingCharges'] as num?)?.toDouble() ?? -1.0,
      rcDepositCharges: (json['rcDepositCharges'] as num?)?.toDouble() ?? -1.0,
      stampDutyFee: (json['stampDuty'] as num?)?.toDouble() ?? -1.0,
      emiAmount: (json['emiAmount'] as num?)?.toDouble(),
      assetCode: json['assetCode'] as String?,
      offerId: json['offerId'] as String?,
      emiDueDate: json['emiDueDate'] as String?,
      cpvWaiver: json['cpvWaiver'] as bool?,
      uwApprovalStatus: json['uwApprovalStatus'] as bool?,
      enableCpvNudge: json['enableCpvNudge'] as bool?,
      canProceedWithCpv: json['canProceedWithCpv'] as bool?,
      repaymentScheduleGeneratedStatus:
          json['repaymentScheduleGeneratedStatus'] as bool?,
      isDeviationConditionsSubmitted:
          json['isDeviationConditionsSubmitted'] as bool?,
      needsUnderwriterApproval: json['needsUnderwriterApproval'] as bool?,
      cpvStatusOutcomes: (json['cpvStatusOutcomes'] as List<dynamic>?)
          ?.map((e) => CpvStatusOutcome.fromJson(e as Map<String, dynamic>))
          .toList(),
      enableInsuranceAddOn: json['enableInsuranceAddOn'] as bool?,
      offerDeviations: (json['offerDeviationsV2'] as List<dynamic>?)
          ?.map((e) => OfferDeviationsData.fromJson(e as Map<String, dynamic>))
          .toList(),
      offerConditions: (json['offerConditions'] as List<dynamic>?)
          ?.map((e) => ConditionsData.fromJson(e as Map<String, dynamic>))
          .toList(),
      cpv: json['cpv'] == null
          ? null
          : CPV.fromJson(json['cpv'] as Map<String, dynamic>),
      sanctionAmountMinCap: (json['sanctionAmountMinCap'] as num?)?.toDouble(),
      sanctionAmountMaxCap: (json['sanctionAmountMaxCap'] as num?)?.toDouble(),
      totalExposureValue: (json['totalExposureValue'] as num?)?.toDouble(),
      deductionsData: (json['deductionCharges'] as List<dynamic>?)
              ?.map((e) =>
                  DeductionsChargesData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      verify: json['verify'] as bool?,
      validUpto: json['validUpto'] as String?,
      valuationCharges: (json['valuationCharges'] as num?)?.toDouble() ?? -1.0,
      payoutDetails: (json['payoutDetails'] as num?)?.toDouble(),
      schemeType: json['schemeType'] as String?,
      isRepaymentModeCash: json['isRepaymentModeCash'] as bool?,
      hardValuation: json['hardValuation'] as bool?,
      enableSubValInsNudge: json['enableSubValInsNudge'] as bool?,
      isSubjectToValuationVerified:
          json['isSubjectToValuationVerified'] as bool?,
      financeAmountRequested:
          (json['financeAmountRequested'] as num?)?.toDouble(),
      caseOnHold: json['caseOnHold'] as bool?,
      isCustomerNotEligible: json['isCustomerNotEligible'] as bool?,
    )
      ..isInvalidOffer = json['isInvalidOffer'] as bool?
      ..primaryInsurer = json['primaryInsurer'] == null
          ? null
          : PrimaryInsurerData.fromJson(
              json['primaryInsurer'] as Map<String, dynamic>);

Map<String, dynamic> _$OfferDataToJson(OfferData instance) => <String, dynamic>{
      'amountSanctioned': instance.amountSanctioned,
      'availUpto': instance.availUpto,
      'rate': instance.rate,
      'tenure': instance.tenure,
      'maximumTenure': instance.maximumTenure,
      'noOfCoApp': instance.noOfCoApplicants,
      'maxNoOfCoApp': instance.maxNoOfCoApplicants,
      'ltv': instance.ltv,
      'instalment': instance.instalment,
      'agreementValue': instance.agreementValue,
      'schemeName': instance.schemeName,
      'processingFee': instance.processingFee,
      'documentationCharges': instance.documentationCharges,
      'serviceCharges': instance.serviceCharge,
      'dealerSubvention': instance.dealerSubvention,
      'customerAIR': instance.customerAir,
      'creditDays': instance.creditDays,
      'repaymentFrequency': instance.repaymentFrequency,
      'cashHandlingCharges': instance.cashHandlingCharges,
      'rcDepositCharges': instance.rcDepositCharges,
      'stampDuty': instance.stampDutyFee,
      'emiAmount': instance.emiAmount,
      'sanctionAmountMaxCap': instance.sanctionAmountMaxCap,
      'sanctionAmountMinCap': instance.sanctionAmountMinCap,
      'totalExposureValue': instance.totalExposureValue,
      'isInvalidOffer': instance.isInvalidOffer,
      'isSelected': instance.isSelected,
      'assetCode': instance.assetCode,
      'offerId': instance.offerId,
      'emiDueDate': instance.emiDueDate,
      'cpvWaiver': instance.cpvWaiver,
      'repaymentScheduleGeneratedStatus':
          instance.repaymentScheduleGeneratedStatus,
      'uwApprovalStatus': instance.uwApprovalStatus,
      'isDeviationConditionsSubmitted': instance.isDeviationConditionsSubmitted,
      'needsUnderwriterApproval': instance.needsUnderwriterApproval,
      'cpvStatusOutcomes': instance.cpvStatusOutcomes,
      'enableCpvNudge': instance.enableCpvNudge,
      'canProceedWithCpv': instance.canProceedWithCpv,
      'offerDeviationsV2': instance.offerDeviations,
      'offerConditions': instance.offerConditions,
      'enableInsuranceAddOn': instance.enableInsuranceAddOn,
      'hardValuation': instance.hardValuation,
      'caseOnHold': instance.caseOnHold,
      'isCustomerNotEligible': instance.isCustomerNotEligible,
      'primaryInsurer': instance.primaryInsurer,
      'cpv': instance.cpv,
      'deductionCharges': instance.deductionsData,
      'verify': instance.verify,
      'validUpto': instance.validUpto,
      'valuationCharges': instance.valuationCharges,
      'payoutDetails': instance.payoutDetails,
      'schemeType': instance.schemeType,
      'isRepaymentModeCash': instance.isRepaymentModeCash,
      'enableSubValInsNudge': instance.enableSubValInsNudge,
      'isSubjectToValuationVerified': instance.isSubjectToValuationVerified,
      'financeAmountRequested': instance.financeAmountRequested,
    };

CPV _$CPVFromJson(Map<String, dynamic> json) => CPV(
      personas: (json['personas'] as List<dynamic>)
          .map((e) => CpvPersona.fromJson(e as Map<String, dynamic>))
          .toList(),
      enableCpvProceed: json['enableCpvProceed'] as bool,
      isCpvRequired: json['isCpvRequired'] as bool,
    );

Map<String, dynamic> _$CPVToJson(CPV instance) => <String, dynamic>{
      'personas': instance.personas,
      'enableCpvProceed': instance.enableCpvProceed,
      'isCpvRequired': instance.isCpvRequired,
    };

CpvPersona _$CpvPersonaFromJson(Map<String, dynamic> json) => CpvPersona(
      name: json['name'] as String,
      customerId: json['customerId'] as String,
      verified: json['verified'] as bool,
      verifiedAtleastOneAddress: json['verifiedOneAddress'] as bool?,
      isCpvRequired: json['isCpvRequired'] as bool?,
    );

Map<String, dynamic> _$CpvPersonaToJson(CpvPersona instance) =>
    <String, dynamic>{
      'name': instance.name,
      'customerId': instance.customerId,
      'verified': instance.verified,
      'verifiedOneAddress': instance.verifiedAtleastOneAddress,
      'isCpvRequired': instance.isCpvRequired,
    };

CpvStatusOutcome _$CpvStatusOutcomeFromJson(Map<String, dynamic> json) =>
    CpvStatusOutcome(
      status: json['status'] as String?,
      outcome: json['outcome'] as String?,
      addressType: json['addressType'] as String?,
    );

Map<String, dynamic> _$CpvStatusOutcomeToJson(CpvStatusOutcome instance) =>
    <String, dynamic>{
      'status': instance.status,
      'outcome': instance.outcome,
      'addressType': instance.addressType,
    };

LeadSubStages _$LeadSubStagesFromJson(Map<String, dynamic> json) =>
    LeadSubStages(
      title: json['title'] as String,
      isEditable: json['isEditable'] as bool,
      jsonKey: json['jsonKey'] as String,
      path: json['path'] as String? ?? "",
      customerState: json['customerState'] as String?,
      applicationState: json['applicationState'] as String?,
      retries: (json['retries'] as num?)?.toInt() ?? 3,
      fields: (json['fields'] as List<dynamic>)
          .map((e) => LeadFields.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeadSubStagesToJson(LeadSubStages instance) =>
    <String, dynamic>{
      'title': instance.title,
      'isEditable': instance.isEditable,
      'jsonKey': instance.jsonKey,
      'fields': instance.fields,
      'path': instance.path,
      'customerState': instance.customerState,
      'applicationState': instance.applicationState,
      'retries': instance.retries,
    };

LeadFields _$LeadFieldsFromJson(Map<String, dynamic> json) => LeadFields(
      uniqueId: json['uniqueId'] as String?,
      fieldTemplate: json['fieldTemplate'] as String,
      title: json['title'] as String,
      isMandatory: json['isMandatory'] as bool,
      isEditable: json['isEditable'] as bool,
      jsonKey: json['jsonKey'] as String,
      tabs: (json['tabs'] as List<dynamic>?)
              ?.map((e) => LeadTabs.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      addOns: (json['addOns'] as List<dynamic>?)
              ?.map((e) => LeadAddOn.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      subJsonKey: json['subJsonKey'] as String? ?? "",
      subTitle: json['subTitle'] as String? ?? "",
      labelText: json['labelText'] as String? ?? "",
      value: json['value'] as String? ?? "",
      fieldLength: (json['fieldLength'] as num?)?.toInt() ?? 0,
      validation: json['validation'] as String? ?? "",
      labelValueList: (json['labelValueList'] as List<dynamic>?)
              ?.map((e) => LabelModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      type: json['type'] as String? ?? "",
      prefix: json['prefix'] as String? ?? "",
      fieldRules: (json['fieldRules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      options: (json['options'] as List<dynamic>?)
              ?.map((e) => e as Object)
              .toList() ??
          const [],
      dynamicOptions: (json['dynamicOptions'] as List<dynamic>?)
              ?.map((e) => SubOptions.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      defaultOption: json['defaultOption'],
      subOptions: (json['subOptions'] as List<dynamic>?)
              ?.map((e) => e as Object)
              .toList() ??
          const [],
      defaultSubOption: json['defaultSubOption'],
      masterCode: json['masterCode'] as String? ?? "",
      isChecked: json['isChecked'] as bool? ?? false,
      isVerified: json['isVerified'] as bool? ?? false,
      suffixHelperText: json['suffixHelperText'] as String? ?? "",
      iconTemplate: json['iconTemplate'] as String? ?? "",
      docId: json['docId'] as String? ?? "",
      salesmanPayout: json['subJsonValue'] == null
          ? null
          : SalesmanPayout.fromJson(
              json['subJsonValue'] as Map<String, dynamic>),
      dealerPayoutAmount: json['dealerPayoutAmount'] as String?,
      retryCount: (json['retryCount'] as num?)?.toInt(),
      path: json['path'] as String?,
      minValue: json['minValue'] as String?,
      epdfStatus: json['epdfStatus'] as String?,
      dmsId: json['dmsId'] as String?,
      gcpId: json['gcpId'] as String?,
    );

Map<String, dynamic> _$LeadFieldsToJson(LeadFields instance) =>
    <String, dynamic>{
      'uniqueId': instance.uniqueId,
      'fieldTemplate': instance.fieldTemplate,
      'title': instance.title,
      'isMandatory': instance.isMandatory,
      'isEditable': instance.isEditable,
      'jsonKey': instance.jsonKey,
      'subJsonKey': instance.subJsonKey,
      'type': instance.type,
      'subTitle': instance.subTitle,
      'labelText': instance.labelText,
      'prefix': instance.prefix,
      'value': instance.value,
      'fieldLength': instance.fieldLength,
      'fieldRules': instance.fieldRules,
      'validation': instance.validation,
      'labelValueList': instance.labelValueList,
      'options': instance.options,
      'dynamicOptions': instance.dynamicOptions,
      'defaultOption': instance.defaultOption,
      'subOptions': instance.subOptions,
      'defaultSubOption': instance.defaultSubOption,
      'masterCode': instance.masterCode,
      'isChecked': instance.isChecked,
      'isVerified': instance.isVerified,
      'suffixHelperText': instance.suffixHelperText,
      'iconTemplate': instance.iconTemplate,
      'tabs': instance.tabs,
      'addOns': instance.addOns,
      'subJsonValue': instance.salesmanPayout,
      'docId': instance.docId,
      'dealerPayoutAmount': instance.dealerPayoutAmount,
      'retryCount': instance.retryCount,
      'path': instance.path,
      'minValue': instance.minValue,
      'epdfStatus': instance.epdfStatus,
      'dmsId': instance.dmsId,
      'gcpId': instance.gcpId,
    };

LeadTabs _$LeadTabsFromJson(Map<String, dynamic> json) => LeadTabs(
      applicantId: json['applicantId'] as String?,
      customerId: json['customerId'] as String?,
      title: json['title'] as String,
      isEditable: json['isEditable'] as bool,
      jsonKey: json['jsonKey'] as String,
      tabFields: (json['tabFields'] as List<dynamic>?)
              ?.map((e) => LeadTabFields.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$LeadTabsToJson(LeadTabs instance) => <String, dynamic>{
      'title': instance.title,
      'isEditable': instance.isEditable,
      'jsonKey': instance.jsonKey,
      'applicantId': instance.applicantId,
      'customerId': instance.customerId,
      'tabFields': instance.tabFields,
    };

LeadAddOn _$LeadAddOnFromJson(Map<String, dynamic> json) => LeadAddOn(
      type: json['instrumentType'] as String,
      cost: json['instrumentCost'] as String,
      financialAmount: json['instrumentFinanceAmout'] as String,
    );

Map<String, dynamic> _$LeadAddOnToJson(LeadAddOn instance) => <String, dynamic>{
      'instrumentType': instance.type,
      'instrumentCost': instance.cost,
      'instrumentFinanceAmout': instance.financialAmount,
    };

LabelModel _$LabelModelFromJson(Map<String, dynamic> json) => LabelModel(
      name: json['name'] as String,
      amount: json['amount'] as String,
      chargeId: json['chargeId'] as String,
    );

Map<String, dynamic> _$LabelModelToJson(LabelModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'amount': instance.amount,
      'chargeId': instance.chargeId,
    };

SalesmanPayout _$SalesmanPayoutFromJson(Map<String, dynamic> json) =>
    SalesmanPayout(
      title: json['title'] as String,
      maxPayout: json['maxPayout'] as String,
      salesmanList: (json['salesmanList'] as List<dynamic>)
          .map((e) => Salesman.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SalesmanPayoutToJson(SalesmanPayout instance) =>
    <String, dynamic>{
      'title': instance.title,
      'maxPayout': instance.maxPayout,
      'salesmanList': instance.salesmanList,
    };

Salesman _$SalesmanFromJson(Map<String, dynamic> json) => Salesman(
      code: json['code'] as String,
      payoutAmount: (json['payoutAmount'] as num).toInt(),
    );

Map<String, dynamic> _$SalesmanToJson(Salesman instance) => <String, dynamic>{
      'code': instance.code,
      'payoutAmount': instance.payoutAmount,
    };

LeadTabFields _$LeadTabFieldsFromJson(Map<String, dynamic> json) =>
    LeadTabFields(
      fieldTemplate: json['fieldTemplate'] as String,
      title: json['title'] as String,
      isMandatory: json['isMandatory'] as bool,
      isEditable: json['isEditable'] as bool,
      jsonKey: json['jsonKey'] as String,
      subJsonKey: json['subJsonKey'] as String? ?? "",
      subTitle: json['subTitle'] as String? ?? "",
      value: json['value'] as String? ?? "",
      fieldLength: (json['fieldLength'] as num?)?.toInt() ?? 0,
      validation: json['validation'] as String? ?? "",
      type: json['type'] as String? ?? "",
      prefix: json['prefix'] as String? ?? "",
      fieldRules: (json['fieldRules'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      options: (json['options'] as List<dynamic>?)
              ?.map((e) => e as Object)
              .toList() ??
          const [],
      defaultOption: json['defaultOption'],
      subOptions: (json['subOptions'] as List<dynamic>?)
              ?.map((e) => e as Object)
              .toList() ??
          const [],
      masterCode: json['masterCode'] as String? ?? "",
      defaultSubOption: json['defaultSubOption'],
      isChecked: json['isChecked'] as bool? ?? false,
      isVerified: json['isVerified'] as bool? ?? false,
      suffixHelperText: json['suffixHelperText'] as String? ?? "",
      iconTemplate: json['iconTemplate'] as String? ?? "",
      epdfStatus: json['epdfStatus'] as String?,
      bankDocumentVerifyStatus:
          json['bankDocumentVerifyStatus'] as String? ?? "",
      pirimidVerifyStatus: json['pirimidVerifyStatus'] as String? ?? "",
      consentReceivedTime: json['consentReceivedTime'] as String? ?? "",
    );

Map<String, dynamic> _$LeadTabFieldsToJson(LeadTabFields instance) =>
    <String, dynamic>{
      'fieldTemplate': instance.fieldTemplate,
      'title': instance.title,
      'isMandatory': instance.isMandatory,
      'isEditable': instance.isEditable,
      'jsonKey': instance.jsonKey,
      'subJsonKey': instance.subJsonKey,
      'type': instance.type,
      'subTitle': instance.subTitle,
      'prefix': instance.prefix,
      'value': instance.value,
      'fieldLength': instance.fieldLength,
      'fieldRules': instance.fieldRules,
      'validation': instance.validation,
      'options': instance.options,
      'defaultOption': instance.defaultOption,
      'masterCode': instance.masterCode,
      'subOptions': instance.subOptions,
      'defaultSubOption': instance.defaultSubOption,
      'isChecked': instance.isChecked,
      'isVerified': instance.isVerified,
      'suffixHelperText': instance.suffixHelperText,
      'iconTemplate': instance.iconTemplate,
      'epdfStatus': instance.epdfStatus,
      'bankDocumentVerifyStatus': instance.bankDocumentVerifyStatus,
      'pirimidVerifyStatus': instance.pirimidVerifyStatus,
      'consentReceivedTime': instance.consentReceivedTime,
    };

BreStatus _$BreStatusFromJson(Map<String, dynamic> json) => BreStatus(
      title: json['title'] as String? ?? "",
      subTitle: json['subTitle'] as String? ?? "",
      status: json['status'] as String? ?? "",
      breNumber: (json['breNumber'] as num?)?.toInt(),
      breStage: json['breStage'] as String?,
    );

Map<String, dynamic> _$BreStatusToJson(BreStatus instance) => <String, dynamic>{
      'title': instance.title,
      'subTitle': instance.subTitle,
      'status': instance.status,
      'breNumber': instance.breNumber,
      'breStage': instance.breStage,
    };

OfferDeviationsData _$OfferDeviationsDataFromJson(Map<String, dynamic> json) =>
    OfferDeviationsData(
      json['personaType'] as String,
      json['personaName'] as String,
      json['customerId'] as String,
      json['deviationPersona'] as String,
      (json['deviations'] as List<dynamic>?)
          ?.map((e) => DeviationsData.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['docIdsMapping'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : DeviationConditionsDocumentModel.fromJson(
                  e as Map<String, dynamic>))
          .toList(),
    )
      ..remarks = json['remarks'] as String?
      ..deferrals = (json['deferrals'] as List<dynamic>?)
          ?.map((e) => DeferralsData.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$OfferDeviationsDataToJson(
        OfferDeviationsData instance) =>
    <String, dynamic>{
      'personaType': instance.personaType,
      'personaName': instance.personaName,
      'customerId': instance.customerId,
      'remarks': instance.remarks,
      'docIdsMapping': instance.docIdsMapping,
      'deviationPersona': instance.deviationPersona,
      'deviations': instance.deviations,
      'deferrals': instance.deferrals,
    };

DeviationConditionsDocumentModel _$DeviationConditionsDocumentModelFromJson(
        Map<String, dynamic> json) =>
    DeviationConditionsDocumentModel(
      docId: json['docId'] as String?,
      gcpId: json['gcpId'] as String?,
      dmsId: json['dmsId'] as String?,
    );

Map<String, dynamic> _$DeviationConditionsDocumentModelToJson(
        DeviationConditionsDocumentModel instance) =>
    <String, dynamic>{
      'docId': instance.docId,
      'gcpId': instance.gcpId,
      'dmsId': instance.dmsId,
    };

DeviationsData _$DeviationsDataFromJson(Map<String, dynamic> json) =>
    DeviationsData(
      json['referStatus'] as String?,
      json['deviationCode'] as String?,
      json['deviationDescription'] as String?,
      json['deviationAuthority'] as String?,
      json['remarks'] as String?,
      (json['docIds'] as List<dynamic>?)?.map((e) => e as String).toList(),
      json['docName'] as String?,
      json['deviationCreditAuthority'] as String?,
    );

Map<String, dynamic> _$DeviationsDataToJson(DeviationsData instance) =>
    <String, dynamic>{
      'referStatus': instance.referStatus,
      'deviationCode': instance.deviationCode,
      'deviationDescription': instance.deviationDescription,
      'deviationAuthority': instance.deviationAuthority,
      'remarks': instance.remarks,
      'docIds': instance.docId,
      'docName': instance.docName,
      'deviationCreditAuthority': instance.deviationCreditAuthority,
    };

DeferralsData _$DeferralsDataFromJson(Map<String, dynamic> json) =>
    DeferralsData(
      json['referStatus'] as String?,
      json['deviationCode'] as String?,
      json['deviationDescription'] as String?,
      json['deviationAuthority'] as String?,
      json['docName'] as String?,
      json['deferralTillDate'] as String?,
    );

Map<String, dynamic> _$DeferralsDataToJson(DeferralsData instance) =>
    <String, dynamic>{
      'referStatus': instance.referStatus,
      'deviationCode': instance.deviationCode,
      'deviationDescription': instance.deviationDescription,
      'deviationAuthority': instance.deviationAuthority,
      'docName': instance.docName,
      'deferralTillDate': instance.deferralTillDate,
    };

ConditionsData _$ConditionsDataFromJson(Map<String, dynamic> json) =>
    ConditionsData(
      json['conditionKey'] as String,
      json['conditionValue'] as String,
      json['remarks'] as String?,
      (json['docIdsMapping'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : DeviationConditionsDocumentModel.fromJson(
                  e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConditionsDataToJson(ConditionsData instance) =>
    <String, dynamic>{
      'conditionKey': instance.conditionKey,
      'conditionValue': instance.conditionValue,
      'remarks': instance.remarks,
      'docIdsMapping': instance.docIdsMapping,
    };

PrimaryInsurerData _$PrimaryInsurerDataFromJson(Map<String, dynamic> json) =>
    PrimaryInsurerData(
      json['name'] as String?,
      json['gender'] as String?,
      json['dob'] as String?,
      json['relationship'] as String?,
      (json['age'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PrimaryInsurerDataToJson(PrimaryInsurerData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'gender': instance.gender,
      'dob': instance.dob,
      'relationship': instance.relationship,
      'age': instance.age,
    };

DeductionsChargesData _$DeductionsChargesDataFromJson(
        Map<String, dynamic> json) =>
    DeductionsChargesData(
      accountType: json['accountType'] as String?,
      chargesData: (json['chargeTypes'] as List<dynamic>?)
          ?.map((e) => ChargesData.fromJson(e as Map<String, dynamic>))
          .toList(),
      closureAmount: json['closureAmount'] as String?,
    );

Map<String, dynamic> _$DeductionsChargesDataToJson(
        DeductionsChargesData instance) =>
    <String, dynamic>{
      'accountType': instance.accountType,
      'closureAmount': instance.closureAmount,
      'chargeTypes': instance.chargesData,
    };

ChargesData _$ChargesDataFromJson(Map<String, dynamic> json) => ChargesData(
      chargeDescription: json['chargeDescription'] as String?,
      chargeAmount: json['chargeAmount'] as String?,
    );

Map<String, dynamic> _$ChargesDataToJson(ChargesData instance) =>
    <String, dynamic>{
      'chargeDescription': instance.chargeDescription,
      'chargeAmount': instance.chargeAmount,
    };
