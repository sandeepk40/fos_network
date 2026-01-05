import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "no_offer_data.dart";

part "lead_resp.g.dart";

@JsonSerializable()
class LeadResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late LeadDetails lead;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LeadResp(
      {required this.status,
      required this.lead,
      this.errorCode = "",
      this.errorResponse});

  factory LeadResp.fromJson(Map<String, dynamic> json) =>
      _$LeadRespFromJson(json);

  Map<String, dynamic> toJson() => _$LeadRespToJson(this);
}

@JsonSerializable()
class LeadDetails {
  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "sapCode")
  final String sapCode;

  @JsonKey(name: "mobileNumber")
  final String mobileNumber;

  @JsonKey(name: "firstName")
  final String firstName;

  @JsonKey(name: "lastName")
  final String lastName;

  @JsonKey(name: "middleName")
  final String middleName;

  @JsonKey(name: "isEccDataChanged")
  final bool isEccDataChanged;

  @JsonKey(name: "createdAt")
  final int createdAt;

  @JsonKey(name: "updatedAt")
  final int updatedAt;

  @JsonKey(name: "header")
  final LeadHeaderCard headerCard;

  @JsonKey(name: "stages")
  final List<LeadPrimaryStages> stages;

  @JsonKey(name: "customerUUID")
  final String customerUUID;

  @JsonKey(name: "branch")
  final String? branch;

  @JsonKey(name: "applicationId")
  final String applicationId;

  @JsonKey(name: "applicantId")
  final String applicantId;

  @JsonKey(name: "caseHistoryPath")
  final String? caseHistoryPath;

  @JsonKey(name: "currentApplicationStatus")
  final String? currentApplicationStatus;

  @JsonKey(name: "applicationState")
  final String? applicationState;

  @JsonKey(name: "coApplicants")
  final List<CoApplicants> coApplicants;

  @JsonKey(name: "guarantors")
  late List<CoApplicants> guarantors;

  @JsonKey(name: "nudgeHeader")
  List<NudgeHeader>? nudgeHeader;

  @JsonKey(name: "isCoappAndGuarEditable")
  late bool isCoAppAndGuarEditable;

  @JsonKey(name: "isEditApplication")
  late bool isEditApplicationEnable;

  @JsonKey(name: "enableCaseOnHold")
  final bool? enableCaseOnHold;

  @JsonKey(name: "enableCustomerNotEligible")
  final bool? enableCustomerNotEligible;

  @JsonKey(name: "enableCustomerNotEligibleForBRE1")
  final bool? enableCustomerNotEligibleForBRE1;

  @JsonKey(name: "dealerCode")
  final String? dealerCode;

  @JsonKey(name: "brokerCode")
  final String? brokerCode;

  @JsonKey(name: "dealerLocationCode")
  final String? dealerLocationCode;

  @JsonKey(name: "caseOnHoldReasons")
  final List<String>? caseOnHoldReasons;

  @JsonKey(name: "customerNotEligibleReasons")
  final List<String>? customerNotEligibleReasons;

  @JsonKey(name: "achandForm60Allowed")
  late bool achandForm60Allowed;

  @JsonKey(name: "assetCode")
  final String? assetCode;

  @JsonKey(name: "assetSegment")
  final String? assetSegment;

  @JsonKey(name: "achallowed")
  late bool achallowed;

  @JsonKey(name: "currentApplicationState")
  final String? currentApplicationState;

  @JsonKey(name: "currentApplicationAction")
  final String? currentApplicationAction;

  @JsonKey(name: "parentContractStatus")
  final String? parentContractStatus;

  @JsonKey(name: "parentContractNumber")
  final String? parentContractNumber;

  LeadDetails(
      {required this.leadId,
      required this.sapCode,
      required this.mobileNumber,
      this.isEccDataChanged = false,
      required this.branch,
      this.firstName = "",
      this.lastName = "",
      this.middleName = "",
      required this.createdAt,
      required this.updatedAt,
      required this.caseHistoryPath,
      required this.headerCard,
      required this.stages,
      this.currentApplicationStatus = "",
      this.applicationState = "",
      this.isEditApplicationEnable = true,
      this.isCoAppAndGuarEditable = true,
      this.coApplicants = const [],
      this.customerUUID = "",
      required this.applicantId,
      this.applicationId = "",
      this.guarantors = const [],
      this.enableCaseOnHold,
      this.enableCustomerNotEligible,
      this.enableCustomerNotEligibleForBRE1,
      this.dealerCode,
      this.brokerCode,
      this.assetCode,
      this.assetSegment,
      this.dealerLocationCode,
      this.caseOnHoldReasons = const [],
      this.customerNotEligibleReasons = const [],
      this.achandForm60Allowed = false,
      this.achallowed = false,
      this.currentApplicationState,
      this.currentApplicationAction,
      this.parentContractNumber,
      this.parentContractStatus});

  factory LeadDetails.fromJson(Map<String, dynamic> json) =>
      _$LeadDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$LeadDetailsToJson(this);
}

@JsonSerializable()
class LeadHeaderCard {
  @JsonKey(name: "fullName")
  final String fullName;

  @JsonKey(name: "mobileNumber")
  final String mobileNumber;

  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "androidTellUri")
  final String androidTellUri;

  @JsonKey(name: "iosTellUri")
  final String iOSTellUri;

  @JsonKey(name: "whatsAppUri")
  final String whatsAppUri;

  LeadHeaderCard(
      {required this.fullName,
      required this.mobileNumber,
      required this.leadId,
      required this.androidTellUri,
      required this.iOSTellUri,
      required this.whatsAppUri});

  factory LeadHeaderCard.fromJson(Map<String, dynamic> json) =>
      _$LeadHeaderCardFromJson(json);

  Map<String, dynamic> toJson() => _$LeadHeaderCardToJson(this);
}

@JsonSerializable()
class LeadPrimaryDetails {
  @JsonKey(name: "stages")
  final List<LeadPrimaryStages> stages;

  LeadPrimaryDetails({required this.stages});

  factory LeadPrimaryDetails.fromJson(Map<String, dynamic> json) =>
      _$LeadPrimaryDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$LeadPrimaryDetailsToJson(this);
}

@JsonSerializable()
class SecondaryApplicant {
  @JsonKey(name: "coApplicants")
  final List<CoApplicants> coApplicants;

  @JsonKey(name: "guarantors")
  late List<CoApplicants> guarantors;

  SecondaryApplicant({required this.coApplicants, this.guarantors = const []});

  factory SecondaryApplicant.fromJson(Map<String, dynamic> json) =>
      _$SecondaryApplicantFromJson(json);

  Map<String, dynamic> toJson() => _$SecondaryApplicantToJson(this);
}

@JsonSerializable()
class CoApplicants {
  @JsonKey(name: "mobileNumber")
  final String mobileNumber;

  @JsonKey(name: "firstName")
  final String firstName;

  @JsonKey(name: "lastName")
  final String lastName;

  @JsonKey(name: "middleName")
  late String middleName;

  @JsonKey(name: "applicantId")
  final String applicantId;

  @JsonKey(name: "customerId")
  final String? customerId;

  @JsonKey(name: "repayer")
  final bool? isRepayer;

  @JsonKey(name: "age")
  final int? age;

  @JsonKey(name: "isCpvNegative")
  final bool? isCpvNegative;

  @JsonKey(name: "form60Checked")
  final bool? form60Checked;
  CoApplicants(
      {required this.mobileNumber,
      required this.firstName,
      required this.lastName,
      required this.applicantId,
      this.middleName = "",
      this.customerId = "",
      this.age,
      this.isRepayer,
      this.isCpvNegative,
      this.form60Checked});

  factory CoApplicants.fromJson(Map<String, dynamic> json) =>
      _$CoApplicantsFromJson(json);

  Map<String, dynamic> toJson() => _$CoApplicantsToJson(this);
}

@JsonSerializable()
class NudgeHeader {
  @JsonKey(name: "label")
  final String? label;

  @JsonKey(name: "date")
  final String? date;

  @JsonKey(name: "path")
  final String? path;

  @JsonKey(name: "jsonKey")
  final String jsonKey;

  @JsonKey(name: "stage")
  final String? stage;

  @JsonKey(name: "customerId")
  final String? customerId;

  @JsonKey(name: "isCpvNegative")
  final bool? isCpvNegative;

  @JsonKey(name: "customerType")
  final String? customerType;

  final CpvNudgeAddress? cpvNudgeAddress;

  NudgeHeader(this.label, this.date, this.path, this.jsonKey, this.stage,
      this.cpvNudgeAddress, this.customerId, this.customerType,
      {this.isCpvNegative});

  factory NudgeHeader.fromJson(Map<String, dynamic> json) =>
      _$NudgeHeaderFromJson(json);

  Map<String, dynamic> toJson() => _$NudgeHeaderToJson(this);
}

@JsonSerializable()
class CpvNudgeAddress {
  String? addressId;
  String? addressType;
  String? isMandatory;
  String? cpvOutcome;
  String? assignerName;
  String? assignerContact;
  String? assigneeName;
  String? assigneeContact;
  String? assignedTo;
  String? assignerUserId;
  String? assignerRemarks;
  String? updatedAt;
  String? customerType;
  String? cpvStatus;
  bool? reAssignEnabled;
  String? cpvID;
  CpvAddressResponse? cpvAddressResponse;
  CpvNudgeAddress(
      {this.addressId,
      this.addressType,
      this.isMandatory,
      this.cpvOutcome,
      this.assignerName,
      this.assignerContact,
      this.assigneeName,
      this.assigneeContact,
      this.assignedTo,
      this.assignerUserId,
      this.assignerRemarks,
      this.updatedAt,
      this.customerType,
      this.cpvStatus,
      this.reAssignEnabled,
      this.cpvID,
      this.cpvAddressResponse});

  factory CpvNudgeAddress.fromJson(Map<String, dynamic> json) =>
      _$CpvNudgeAddressFromJson(json);

  Map<String, dynamic> toJson() => _$CpvNudgeAddressToJson(this);
}

@JsonSerializable()
class CpvAddressResponse {
  String? addressLine1;
  String? addressLine2;
  String? addressLine3;
  String? pincode;
  String? city;
  String? taluk;
  String? district;
  String? state;

  CpvAddressResponse(
      {this.addressLine1,
      this.addressLine2,
      this.addressLine3,
      this.pincode,
      this.city,
      this.taluk,
      this.district,
      this.state});

  factory CpvAddressResponse.fromJson(Map<String, dynamic> json) =>
      _$CpvAddressResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CpvAddressResponseToJson(this);
}

@JsonSerializable()
class Guarantors {
  @JsonKey(name: "mobileNumber")
  final String mobileNumber;

  @JsonKey(name: "firstName")
  final String firstName;

  @JsonKey(name: "lastName")
  final String lastName;

  @JsonKey(name: "middleName")
  late String middleName;

  @JsonKey(name: "applicantId")
  final String applicantId;

  Guarantors(
      {required this.mobileNumber,
      required this.firstName,
      required this.lastName,
      required this.applicantId,
      this.middleName = ""});

  factory Guarantors.fromJson(Map<String, dynamic> json) =>
      _$GuarantorsFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorsToJson(this);
}

@JsonSerializable()
class LeadPrimaryStages {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "subTitle")
  final String subTitle;

  @JsonKey(name: "redirectToDocUploadPage")
  late bool redirectToDocUploadPage;

  @JsonKey(name: "stepperSubTitle")
  final String stepperSubTitle;

  @JsonKey(name: "iconTemplate")
  final String iconTemplate;

  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "disbursement")
  late Disbursement? disbursement;

  @JsonKey(name: "subStages")
  final List<LeadSubStages> subStages;

  @JsonKey(name: "offerCardStage")
  late LeadOfferCards? offerCardStages;

  @JsonKey(name: "noOfferData")
  late NoOfferData? noOfferData;

  @JsonKey(name: "breStatus")
  late BreStatus? breStatus;

  @JsonKey(name: "path")
  late String path;

  @JsonKey(name: "doIssuance")
  late DoIssuance? doIssuance;

  @JsonKey(name: "enableRepaymentSchedule")
  late bool? enableRepaymentSchedule;

  @JsonKey(name: "enablePayoutDetail")
  late bool? enablePayoutDetail;

  @JsonKey(name: "assetCategory")
  String? assetCategory;

  @JsonKey(name: "enableAddIncomeDetails")
  late bool? enableAddIncomeDetails;

  @JsonKey(name: "enableAddCoApplicant")
  late bool? enableAddCoApplicant;

  @JsonKey(name: "enableCaseOnHold")
  late bool? enableCaseOnHold;

  @JsonKey(name: "enableCustomerNotEligible")
  late bool? enableCustomerNotEligible;

  @JsonKey(name: "enableCustomerNotEligibleForBRE1")
  late bool? enableCustomerNotEligibleForBRE1;

  @JsonKey(name: "caseOnHoldReasons")
  final List<String>? caseOnHoldReasons;

  @JsonKey(name: "customerNotEligibleReasons")
  final List<String>? customerNotEligibleReasons;

  LeadPrimaryStages({
    required this.title,
    required this.subTitle,
    required this.stepperSubTitle,
    required this.iconTemplate,
    required this.status,
    required this.subStages,
    this.redirectToDocUploadPage = false,
    this.disbursement,
    this.path = "",
    this.offerCardStages,
    this.noOfferData,
    this.doIssuance,
    this.enableRepaymentSchedule,
    this.enablePayoutDetail,
    this.assetCategory,
    this.enableAddIncomeDetails,
    this.enableAddCoApplicant,
    this.enableCaseOnHold,
    this.enableCustomerNotEligible,
    this.enableCustomerNotEligibleForBRE1,
    this.caseOnHoldReasons,
    this.customerNotEligibleReasons,
  });

  factory LeadPrimaryStages.fromJson(Map<String, dynamic> json) =>
      _$LeadPrimaryStagesFromJson(json);

  Map<String, dynamic> toJson() => _$LeadPrimaryStagesToJson(this);
}

@JsonSerializable()
class Disbursement {
  @JsonKey(name: "generationStatus")
  late String generationStatus;

  @JsonKey(name: "estampStatus")
  late String estampStatus;

  @JsonKey(name: "disbursementStatus")
  late String disbursementStatus;

  @JsonKey(name: "documents")
  late List<DocumentCard> documents;

  @JsonKey(name: "errorMessage")
  late String errorMessage;

  Disbursement(
      {this.disbursementStatus = "",
      this.generationStatus = "",
      this.estampStatus = "",
      this.documents = const [],
      this.errorMessage = ""});

  factory Disbursement.fromJson(Map<String, dynamic> json) =>
      _$DisbursementFromJson(json);

  Map<String, dynamic> toJson() => _$DisbursementToJson(this);
}

@JsonSerializable()
class DoIssuance {
  @JsonKey(name: "fieldsList")
  late List<FieldsList> fieldsList;

  DoIssuance({this.fieldsList = const []});

  factory DoIssuance.fromJson(Map<String, dynamic> json) =>
      _$DoIssuanceFromJson(json);

  Map<String, dynamic> toJson() => _$DoIssuanceToJson(this);
}

@JsonSerializable()
class FieldsList {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "templateType")
  final String templateType;

  @JsonKey(name: "subTitle")
  final String subTitle;

  @JsonKey(name: "selectedIndex")
  final int selectedIndex;

  @JsonKey(name: "isDealerTaEnabled")
  final bool isDealerTaEnabled;

  @JsonKey(name: "isEnabled")
  final bool isEnabled;

  @JsonKey(name: "optionsList")
  final List<String> optionsList;

  @JsonKey(name: "comment")
  final String comment;

  @JsonKey(name: "errorCode")
  final String errorCode;

  @JsonKey(name: "errorMessage")
  final String errorMessage;

  FieldsList(
      {this.title = "",
      required this.templateType,
      this.subTitle = "",
      this.selectedIndex = 0,
      this.isDealerTaEnabled = false,
      this.isEnabled = false,
      this.optionsList = const [],
      this.comment = "",
      this.errorCode = "",
      this.errorMessage = ""});

  factory FieldsList.fromJson(Map<String, dynamic> json) =>
      _$FieldsListFromJson(json);

  Map<String, dynamic> toJson() => _$FieldsListToJson(this);
}

@JsonSerializable()
class DocumentCard {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "templateType")
  final String templateType;

  @JsonKey(name: "bankAccounts")
  late List<BankAccountDetails> bankAccounts;

  @JsonKey(name: "selectedOption")
  final String selectedOption;

  @JsonKey(name: "selectedIndex")
  final int selectedIndex;

  @JsonKey(name: "isEnabled")
  final bool isEnabled;

  @JsonKey(name: "optionLinksText")
  final List<String> optionLinksText;

  @JsonKey(name: "optionsLinksStatus")
  final List<String> optionsLinksStatus;

  @JsonKey(name: "optionsList")
  final List<String> optionsList;

  @JsonKey(name: "bankDetailId")
  final String bankDetailId;

  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "mandate")
  late List<MandateDetails> mandateList;

  @JsonKey(name: "documentURL")
  late String documentURL;

  @JsonKey(name: "mandatory")
  late bool mandatory;

  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "isBiometricEnabled")
  final bool isBiometricEnabled;

  @JsonKey(name: "templateOption")
  late List<TemplateOption> templateOption;

  DocumentCard({
    this.title = "",
    required this.templateType,
    this.bankDetailId = "",
    this.selectedOption = "",
    this.customerId = "",
    this.documentURL = "",
    this.mandatory = false,
    this.status = "",
    this.bankAccounts = const [],
    this.mandateList = const [],
    this.templateOption = const [],
    this.selectedIndex = 0,
    this.isEnabled = true,
    this.isBiometricEnabled = false,
    this.optionLinksText = const [],
    this.optionsLinksStatus = const [],
    this.optionsList = const [],
  });

  factory DocumentCard.fromJson(Map<String, dynamic> json) =>
      _$DocumentCardFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentCardToJson(this);
}

@JsonSerializable()
class MandateDetails {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "templateType")
  final String templateType;

  @JsonKey(name: "tiles")
  late List<TileDetails> tiles;

  @JsonKey(name: "documentURL")
  late String documentURL;

  @JsonKey(name: "documentId")
  late String? documentId;

  @JsonKey(name: "isCPCSentback")
  late bool isCPCSentback;

  @JsonKey(name: "subOptions")
  final List<SubOptions> subOptions;

  @JsonKey(name: "isEditable")
  late bool isEditable;

  @JsonKey(name: "isMandatory")
  late bool isMandatory;

  @JsonKey(name: "value")
  late String value;

  @JsonKey(name: "minValue")
  late String minValue;

  @JsonKey(name: "maxValue")
  late String maxValue;

  @JsonKey(name: "jsonKey")
  late String jsonKey;

  MandateDetails(
      {required this.title,
      required this.templateType,
      this.subOptions = const [],
      this.isEditable = false,
      this.isMandatory = false,
      this.value = "",
      this.minValue = "",
      this.maxValue = "",
      this.tiles = const [],
      this.documentURL = "",
      this.jsonKey = "",
      this.documentId,
      this.isCPCSentback = false});

  factory MandateDetails.fromJson(Map<String, dynamic> json) =>
      _$MandateDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$MandateDetailsToJson(this);
}

@JsonSerializable()
class TileDetails {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "templateType")
  final String templateType;

  @JsonKey(name: "subOptions")
  final List<SubOptions> subOptions;

  @JsonKey(name: "documentURL")
  late String documentURL;

  @JsonKey(name: "subTitle")
  late String subtitle;

  @JsonKey(name: "documentType")
  late String documentType;

  @JsonKey(name: "documentFormat")
  late String documentFormat;

  @JsonKey(name: "documentId")
  late String documentId;

  @JsonKey(name: "isCPCSentback")
  late bool isCPCSentback;

  TileDetails(
      {required this.title,
      required this.templateType,
      this.subOptions = const [],
      this.documentURL = "",
      this.subtitle = "",
      this.documentType = "",
      this.documentFormat = "",
      this.documentId = "",
      this.isCPCSentback = false});

  factory TileDetails.fromJson(Map<String, dynamic> json) =>
      _$TileDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$TileDetailsToJson(this);
}

@JsonSerializable()
class SubOptions {
  @JsonKey(name: "title")
  final String title;
  @JsonKey(name: "isEnabled")
  final bool isEnabled;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "isResendLink")
  final bool? isResendLink;
  @JsonKey(name: "errorMessage")
  final String? errorMessage;
  SubOptions(
      {required this.title,
      required this.isEnabled,
      this.status,
      this.errorMessage,
      this.isResendLink});

  factory SubOptions.fromJson(Map<String, dynamic> json) =>
      _$SubOptionsFromJson(json);

  Map<String, dynamic> toJson() => _$SubOptionsToJson(this);
}

@JsonSerializable()
class BankAccountDetails {
  @JsonKey(name: "accountHolderName")
  final String accountHolderName;

  @JsonKey(name: "bankName")
  final String bankName;

  @JsonKey(name: "accountNumber")
  final String accountNumber;

  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "bankDetailId")
  final String bankDetailId;

  @JsonKey(name: "customerType")
  final String customerType;

  @JsonKey(name: "isApplicantDefault")
  final bool isApplicantDefault;

  BankAccountDetails(
      {required this.accountHolderName,
      required this.bankName,
      required this.accountNumber,
      required this.customerId,
      required this.bankDetailId,
      required this.customerType,
      required this.isApplicantDefault});

  factory BankAccountDetails.fromJson(Map<String, dynamic> json) =>
      _$BankAccountDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$BankAccountDetailsToJson(this);
}

@JsonSerializable()
class TemplateOption {
  @JsonKey(name: "type")
  final String type;

  TemplateOption({required this.type});

  factory TemplateOption.fromJson(Map<String, dynamic> json) =>
      _$TemplateOptionFromJson(json);

  Map<String, dynamic> toJson() => _$TemplateOptionToJson(this);
}

@JsonSerializable()
class LeadOfferCards {
  @JsonKey(name: "cardTemplate")
  final String cardTemplate;

  @JsonKey(name: "jsonKey")
  final String jsonKey;

  @JsonKey(name: "data")
  final List<OfferData> data;

  LeadOfferCards(
      {required this.cardTemplate, required this.jsonKey, required this.data});

  factory LeadOfferCards.fromJson(Map<String, dynamic> json) =>
      _$LeadOfferCardsFromJson(json);

  Map<String, dynamic> toJson() => _$LeadOfferCardsToJson(this);
}

@JsonSerializable()
class OfferData {
  @JsonKey(name: "amountSanctioned")
  final double amountSanctioned;

  @JsonKey(name: "availUpto")
  final double availUpto;

  @JsonKey(name: "rate")
  final double rate;

  @JsonKey(name: "tenure")
  final int tenure;

  @JsonKey(name: "maximumTenure", defaultValue: 0)
  final int? maximumTenure;

  @JsonKey(name: "noOfCoApp", defaultValue: 0)
  final int? noOfCoApplicants;

  @JsonKey(name: "maxNoOfCoApp", defaultValue: 0)
  final int? maxNoOfCoApplicants;

  @JsonKey(name: "ltv")
  final double ltv;

  @JsonKey(name: "instalment")
  late double instalment;

  @JsonKey(name: "agreementValue")
  late double? agreementValue;

  @JsonKey(name: "schemeName")
  late String? schemeName;

  @JsonKey(name: "processingFee", defaultValue: -1.0)
  late double? processingFee;

  @JsonKey(name: "documentationCharges", defaultValue: -1.0)
  late double? documentationCharges;

  @JsonKey(name: "serviceCharges", defaultValue: -1.0)
  late double? serviceCharge;

  @JsonKey(name: "dealerSubvention", defaultValue: "")
  late String? dealerSubvention;

  @JsonKey(name: "customerAIR")
  late String? customerAir;

  @JsonKey(name: "creditDays", defaultValue: "")
  late String? creditDays;

  @JsonKey(name: "repaymentFrequency", defaultValue: "")
  late String? repaymentFrequency;

  @JsonKey(name: "cashHandlingCharges", defaultValue: -1.0)
  late double? cashHandlingCharges;

  @JsonKey(name: "rcDepositCharges", defaultValue: -1.0)
  late double? rcDepositCharges;

  @JsonKey(name: "stampDuty", defaultValue: -1.0)
  late double? stampDutyFee;

  @JsonKey(name: "emiAmount")
  late double? emiAmount;

  @JsonKey(name: "sanctionAmountMaxCap")
  late double? sanctionAmountMaxCap;

  @JsonKey(name: "sanctionAmountMinCap")
  late double? sanctionAmountMinCap;

  @JsonKey(name: "totalExposureValue")
  late double? totalExposureValue;

  @JsonKey(name: "isInvalidOffer")
  late bool? isInvalidOffer;

  @JsonKey(name: "isSelected")
  final bool? isSelected;

  @JsonKey(name: "assetCode")
  late String? assetCode;

  @JsonKey(name: "offerId")
  final String? offerId;

  @JsonKey(name: "emiDueDate")
  final String? emiDueDate;

  @JsonKey(name: "cpvWaiver")
  final bool? cpvWaiver;

  @JsonKey(name: "repaymentScheduleGeneratedStatus")
  final bool? repaymentScheduleGeneratedStatus;

  @JsonKey(name: "uwApprovalStatus")
  final bool? uwApprovalStatus;

  @JsonKey(name: "isDeviationConditionsSubmitted")
  final bool? isDeviationConditionsSubmitted;

  @JsonKey(name: "needsUnderwriterApproval")
  final bool? needsUnderwriterApproval;

  @JsonKey(name: "cpvStatusOutcomes")
  final List<CpvStatusOutcome>? cpvStatusOutcomes;

  @JsonKey(name: "enableCpvNudge")
  final bool? enableCpvNudge;

  @JsonKey(name: "canProceedWithCpv")
  final bool? canProceedWithCpv;

  @JsonKey(name: "offerDeviationsV2")
  late List<OfferDeviationsData>? offerDeviations;

  @JsonKey(name: "offerConditions")
  late List<ConditionsData>? offerConditions;

  @JsonKey(name: "enableInsuranceAddOn")
  final bool? enableInsuranceAddOn;

  @JsonKey(name: "hardValuation")
  final bool? hardValuation;

  @JsonKey(name: "caseOnHold")
  final bool? caseOnHold;

  @JsonKey(name: "isCustomerNotEligible")
  final bool? isCustomerNotEligible;

  @JsonKey(name: "primaryInsurer")
  late PrimaryInsurerData? primaryInsurer;

  @JsonKey(name: "cpv")
  late CPV? cpv;

  @JsonKey(name: "deductionCharges")
  late List<DeductionsChargesData>? deductionsData;

  @JsonKey(name: "verify")
  late bool? verify;

  @JsonKey(name: "validUpto")
  late String? validUpto;

  @JsonKey(name: "valuationCharges", defaultValue: -1.0)
  late double? valuationCharges;

  @JsonKey(name: "payoutDetails")
  late double? payoutDetails;

  @JsonKey(name: "schemeType")
  late String? schemeType;

  @JsonKey(name: "isRepaymentModeCash")
  final bool? isRepaymentModeCash;

  @JsonKey(name: "enableSubValInsNudge")
  final bool? enableSubValInsNudge;

  @JsonKey(name: "isSubjectToValuationVerified")
  final bool? isSubjectToValuationVerified;

  @JsonKey(name: "financeAmountRequested")
  final double? financeAmountRequested;

  OfferData({
    required this.amountSanctioned,
    required this.availUpto,
    required this.rate,
    required this.tenure,
    required this.maximumTenure,
    required this.noOfCoApplicants,
    required this.maxNoOfCoApplicants,
    required this.ltv,
    required this.instalment,
    required this.isSelected,
    required this.repaymentFrequency,
    required this.dealerSubvention,
    required this.creditDays,
    this.customerAir,
    this.processingFee,
    this.agreementValue,
    this.schemeName,
    this.documentationCharges,
    this.serviceCharge,
    this.cashHandlingCharges,
    this.rcDepositCharges,
    this.stampDutyFee,
    this.emiAmount,
    this.assetCode,
    this.offerId,
    this.emiDueDate,
    this.cpvWaiver,
    this.uwApprovalStatus,
    this.enableCpvNudge,
    this.canProceedWithCpv,
    this.repaymentScheduleGeneratedStatus,
    this.isDeviationConditionsSubmitted,
    this.needsUnderwriterApproval,
    this.cpvStatusOutcomes,
    this.enableInsuranceAddOn,
    this.offerDeviations,
    this.offerConditions,
    this.cpv,
    this.sanctionAmountMinCap,
    this.sanctionAmountMaxCap,
    this.totalExposureValue,
    this.deductionsData = const [],
    this.verify,
    this.validUpto,
    this.valuationCharges,
    this.payoutDetails,
    this.schemeType,
    this.isRepaymentModeCash,
    this.hardValuation,
    this.enableSubValInsNudge,
    this.isSubjectToValuationVerified,
    this.financeAmountRequested,
    this.caseOnHold,
    this.isCustomerNotEligible,
  });

  factory OfferData.fromJson(Map<String, dynamic> json) =>
      _$OfferDataFromJson(json);

  Map<String, dynamic> toJson() => _$OfferDataToJson(this);
}

@JsonSerializable()
class CPV {
  @JsonKey(name: "personas")
  final List<CpvPersona> personas;

  @JsonKey(name: "enableCpvProceed")
  final bool enableCpvProceed;

  @JsonKey(name: "isCpvRequired")
  final bool isCpvRequired;

  CPV(
      {required this.personas,
      required this.enableCpvProceed,
      required this.isCpvRequired});

  factory CPV.fromJson(Map<String, dynamic> json) => _$CPVFromJson(json);

  Map<String, dynamic> toJson() => _$CPVToJson(this);
}

@JsonSerializable()
class CpvPersona {
  @JsonKey(name: "name")
  final String name;

  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "verified")
  final bool verified;
  //TODO: Merge Fix - Previously It is not optional.
  @JsonKey(name: "verifiedOneAddress")
  final bool? verifiedAtleastOneAddress;

  @JsonKey(name: "isCpvRequired")
  final bool? isCpvRequired;

  CpvPersona(
      {required this.name,
      required this.customerId,
      required this.verified,
      required this.verifiedAtleastOneAddress,
      required this.isCpvRequired});

  factory CpvPersona.fromJson(Map<String, dynamic> json) =>
      _$CpvPersonaFromJson(json);

  Map<String, dynamic> toJson() => _$CpvPersonaToJson(this);
}

@JsonSerializable()
class CpvStatusOutcome {
  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "outcome")
  final String? outcome;

  @JsonKey(name: "addressType")
  final String? addressType;

  CpvStatusOutcome({this.status, this.outcome, this.addressType});

  factory CpvStatusOutcome.fromJson(Map<String, dynamic> json) =>
      _$CpvStatusOutcomeFromJson(json);

  Map<String, dynamic> toJson() => _$CpvStatusOutcomeToJson(this);
}

@JsonSerializable()
class LeadSubStages {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "isEditable")
  final bool isEditable;

  @JsonKey(name: "jsonKey")
  final String jsonKey;

  @JsonKey(name: "fields")
  final List<LeadFields> fields;

  @JsonKey(name: "path")
  late String path;

  @JsonKey(name: "customerState")
  late String? customerState;

  @JsonKey(name: "applicationState")
  late String? applicationState;

  @JsonKey(name: "retries")
  final int retries;

  LeadSubStages(
      {required this.title,
      required this.isEditable,
      required this.jsonKey,
      this.path = "",
      this.customerState,
      this.applicationState,
      this.retries = 3,
      required this.fields});

  factory LeadSubStages.fromJson(Map<String, dynamic> json) =>
      _$LeadSubStagesFromJson(json);

  Map<String, dynamic> toJson() => _$LeadSubStagesToJson(this);
}

@JsonSerializable()
class LeadFields {
  @JsonKey(name: "uniqueId")
  final String? uniqueId;

  @JsonKey(name: "fieldTemplate")
  final String fieldTemplate;

  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "isMandatory")
  final bool isMandatory;

  @JsonKey(name: "isEditable")
  final bool isEditable;

  @JsonKey(name: "jsonKey")
  final String jsonKey;

  @JsonKey(name: "subJsonKey")
  late String subJsonKey;

  @JsonKey(name: "type")
  late String type;

  @JsonKey(name: "subTitle")
  late String subTitle;

  @JsonKey(name: "labelText")
  late String labelText;

  @JsonKey(name: "prefix")
  late String prefix;

  @JsonKey(name: "value")
  late String value;

  @JsonKey(name: "fieldLength")
  late int fieldLength;

  @JsonKey(name: "fieldRules")
  late List<String> fieldRules;

  @JsonKey(name: "validation")
  late String validation;

  @JsonKey(name: "labelValueList")
  late List<LabelModel> labelValueList;

  @JsonKey(name: "options")
  late List<Object> options = [];

  @JsonKey(name: "dynamicOptions")
  late List<SubOptions> dynamicOptions = [];

  @JsonKey(name: "defaultOption")
  late Object? defaultOption;

  @JsonKey(name: "subOptions")
  late List<Object> subOptions = [];

  @JsonKey(name: "defaultSubOption")
  late Object? defaultSubOption;

  @JsonKey(name: "masterCode")
  late String masterCode = "";

  @JsonKey(name: "isChecked")
  late bool isChecked = false;

  @JsonKey(name: "isVerified")
  late bool isVerified = false;

  @JsonKey(name: "suffixHelperText")
  late String suffixHelperText = "";

  @JsonKey(name: "iconTemplate")
  late String iconTemplate;

  @JsonKey(name: "tabs")
  late List<LeadTabs> tabs;

  @JsonKey(name: "addOns")
  late List<LeadAddOn> addOns;

  @JsonKey(name: "subJsonValue")
  late SalesmanPayout? salesmanPayout;

  @JsonKey(name: "docId")
  late String docId = "";

  @JsonKey(name: "dealerPayoutAmount")
  late String? dealerPayoutAmount;

  @JsonKey(name: "retryCount")
  late int? retryCount;

  @JsonKey(name: "path")
  late String? path;

  @JsonKey(name: "minValue")
  late String? minValue;
  @JsonKey(name: "epdfStatus")
  final String? epdfStatus;

@JsonKey(name: "dmsId")
  final String? dmsId;
  @JsonKey(name: "gcpId")
  final String? gcpId;

  LeadFields(
      {this.uniqueId,
      required this.fieldTemplate,
      required this.title,
      required this.isMandatory,
      required this.isEditable,
      required this.jsonKey,
      this.tabs = const [],
      this.addOns = const [],
      this.subJsonKey = "",
      this.subTitle = "",
      this.labelText = "",
      this.value = "",
      this.fieldLength = 0,
      this.validation = "",
      this.labelValueList = const [],
      this.type = "",
      this.prefix = "",
      this.fieldRules = const [],
      this.options = const [],
      this.dynamicOptions = const [],
      this.defaultOption,
      this.subOptions = const [],
      this.defaultSubOption,
      this.masterCode = "",
      this.isChecked = false,
      this.isVerified = false,
      this.suffixHelperText = "",
      this.iconTemplate = "",
      this.docId = "",
      this.salesmanPayout,
      this.dealerPayoutAmount,
      this.retryCount,
      this.path,
      this.minValue,
    this.epdfStatus,
    this.dmsId,
    this.gcpId,
  });

  factory LeadFields.fromJson(Map<String, dynamic> json) =>
      _$LeadFieldsFromJson(json);

  Map<String, dynamic> toJson() => _$LeadFieldsToJson(this);
}

@JsonSerializable()
class LeadTabs {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "isEditable")
  final bool isEditable;

  @JsonKey(name: "jsonKey")
  final String jsonKey;

  @JsonKey(name: "applicantId")
  final String? applicantId;

  @JsonKey(name: "customerId")
  final String? customerId;

  @JsonKey(name: "tabFields")
  late List<LeadTabFields> tabFields;

  LeadTabs(
      {this.applicantId,
      this.customerId,
      required this.title,
      required this.isEditable,
      required this.jsonKey,
      this.tabFields = const []});

  factory LeadTabs.fromJson(Map<String, dynamic> json) =>
      _$LeadTabsFromJson(json);

  Map<String, dynamic> toJson() => _$LeadTabsToJson(this);
}

@JsonSerializable()
class LeadAddOn {
  @JsonKey(name: "instrumentType")
  final String type;

  @JsonKey(name: "instrumentCost")
  final String cost;

  @JsonKey(name: "instrumentFinanceAmout")
  final String financialAmount;

  LeadAddOn(
      {required this.type, required this.cost, required this.financialAmount});

  factory LeadAddOn.fromJson(Map<String, dynamic> json) =>
      _$LeadAddOnFromJson(json);

  Map<String, dynamic> toJson() => _$LeadAddOnToJson(this);
}

@JsonSerializable()
class LabelModel {
  @JsonKey(name: "name")
  final String name;

  @JsonKey(name: "amount")
  final String amount;

  @JsonKey(name: "chargeId")
  final String chargeId;

  LabelModel({required this.name, required this.amount, required this.chargeId});

  factory LabelModel.fromJson(Map<String, dynamic> json) =>
      _$LabelModelFromJson(json);

  Map<String, dynamic> toJson() => _$LabelModelToJson(this);
}

@JsonSerializable()
class SalesmanPayout {
  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "maxPayout")
  final String maxPayout;

  @JsonKey(name: "salesmanList")
  final List<Salesman> salesmanList;

  SalesmanPayout(
      {required this.title,
      required this.maxPayout,
      required this.salesmanList});

  factory SalesmanPayout.fromJson(Map<String, dynamic> json) =>
      _$SalesmanPayoutFromJson(json);

  Map<String, dynamic> toJson() => _$SalesmanPayoutToJson(this);
}

@JsonSerializable()
class Salesman {
  @JsonKey(name: "code")
  final String code;

  @JsonKey(name: "payoutAmount")
  final int payoutAmount;

  Salesman({required this.code, required this.payoutAmount});

  factory Salesman.fromJson(Map<String, dynamic> json) =>
      _$SalesmanFromJson(json);

  Map<String, dynamic> toJson() => _$SalesmanToJson(this);
}

@JsonSerializable()
class LeadTabFields {
  @JsonKey(name: "fieldTemplate")
  final String fieldTemplate;

  @JsonKey(name: "title")
  final String title;

  @JsonKey(name: "isMandatory")
  final bool isMandatory;

  @JsonKey(name: "isEditable")
  final bool isEditable;

  @JsonKey(name: "jsonKey")
  final String jsonKey;

  @JsonKey(name: "subJsonKey")
  late String subJsonKey;

  @JsonKey(name: "type")
  late String type;

  @JsonKey(name: "subTitle")
  late String subTitle;

  @JsonKey(name: "prefix")
  late String prefix;

  @JsonKey(name: "value")
  late String value;

  @JsonKey(name: "fieldLength")
  late int fieldLength;

  @JsonKey(name: "fieldRules")
  late List<String> fieldRules;

  @JsonKey(name: "validation")
  late String validation;

  @JsonKey(name: "options")
  late List<Object> options = [];

  @JsonKey(name: "defaultOption")
  late Object? defaultOption;

  @JsonKey(name: "masterCode")
  late String masterCode = "";

  @JsonKey(name: "subOptions")
  late List<Object> subOptions = [];

  @JsonKey(name: "defaultSubOption")
  late Object? defaultSubOption;

  @JsonKey(name: "isChecked")
  late bool isChecked = false;

  @JsonKey(name: "isVerified")
  late bool isVerified = false;

  @JsonKey(name: "suffixHelperText")
  late String suffixHelperText = "";

  @JsonKey(name: "iconTemplate")
  late String iconTemplate;
  @JsonKey(name: "epdfStatus")
  late String? epdfStatus;

  @JsonKey(name: "bankDocumentVerifyStatus")
  late String bankDocumentVerifyStatus;

  @JsonKey(name: "pirimidVerifyStatus")
  late String pirimidVerifyStatus;

  @JsonKey(name: "consentReceivedTime")
  late String consentReceivedTime;

  LeadTabFields({
    required this.fieldTemplate,
    required this.title,
    required this.isMandatory,
    required this.isEditable,
    required this.jsonKey,
    this.subJsonKey = "",
    this.subTitle = "",
    this.value = "",
    this.fieldLength = 0,
    this.validation = "",
    this.type = "",
    this.prefix = "",
    this.fieldRules = const [],
    this.options = const [],
    this.defaultOption,
    this.subOptions = const [],
    this.masterCode = "",
    this.defaultSubOption,
    this.isChecked = false,
    this.isVerified = false,
    this.suffixHelperText = "",
    this.iconTemplate = "",
    this.epdfStatus,
    this.bankDocumentVerifyStatus = "",
    this.pirimidVerifyStatus = "",
    this.consentReceivedTime = "",
  });

  factory LeadTabFields.fromJson(Map<String, dynamic> json) =>
      _$LeadTabFieldsFromJson(json);

  Map<String, dynamic> toJson() => _$LeadTabFieldsToJson(this);
}

@JsonSerializable()
class BreStatus {
  @JsonKey(name: "title")
  late String title;

  @JsonKey(name: "subTitle")
  late String subTitle;

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "breNumber")
  late int? breNumber;

  @JsonKey(name: "breStage")
  late String? breStage;

  BreStatus({
    this.title = "",
    this.subTitle = "",
    this.status = "",
    this.breNumber,
    this.breStage,
  });

  factory BreStatus.fromJson(Map<String, dynamic> json) =>
      _$BreStatusFromJson(json);

  Map<String, dynamic> toJson() => _$BreStatusToJson(this);
}

@JsonSerializable()
class OfferDeviationsData {
  @JsonKey(name: "personaType")
  late String personaType;
  @JsonKey(name: "personaName")
  late String personaName;
  @JsonKey(name: "customerId")
  late String customerId;
  @JsonKey(name: "remarks")
  late String? remarks;
  @JsonKey(name: "docIdsMapping")
  late List<DeviationConditionsDocumentModel?>? docIdsMapping;
  @JsonKey(name: "deviationPersona")
  late String deviationPersona;
  @JsonKey(name: "deviations")
  late List<DeviationsData>? deviations;
  @JsonKey(name: "deferrals")
  late List<DeferralsData>? deferrals;

  OfferDeviationsData(this.personaType, this.personaName, this.customerId,
    this.deviationPersona,
    this.deviations,
    this.docIdsMapping,
  );

  factory OfferDeviationsData.fromJson(Map<String, dynamic> json) =>
      _$OfferDeviationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$OfferDeviationsDataToJson(this);
}

@JsonSerializable()
class DeviationConditionsDocumentModel {
  DeviationConditionsDocumentModel({
    required this.docId,
    this.gcpId,
    this.dmsId,
  });

  @JsonKey(name: "docId")
  final String? docId;

  @JsonKey(name: "gcpId")
  String? gcpId;

  @JsonKey(name: "dmsId")
  String? dmsId;

  factory DeviationConditionsDocumentModel.fromJson(
          Map<String, dynamic> json) =>
      _$DeviationConditionsDocumentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DeviationConditionsDocumentModelToJson(this);
}

@JsonSerializable()
class DeviationsData {
  @JsonKey(name: "referStatus")
  late String? referStatus;
  @JsonKey(name: "deviationCode")
  late String? deviationCode;
  @JsonKey(name: "deviationDescription")
  late String? deviationDescription;
  @JsonKey(name: "deviationAuthority")
  late String? deviationAuthority;
  @JsonKey(name: "remarks")
  late String? remarks;
  @JsonKey(name: "docIds")
  late List<String>? docId;
  @JsonKey(name: "docName")
  late String? docName;
  @JsonKey(name: "deviationCreditAuthority")
  late String? deviationCreditAuthority;
  DeviationsData(
      this.referStatus,
      this.deviationCode,
      this.deviationDescription,
      this.deviationAuthority,
      this.remarks,
      this.docId,
      this.docName,
      this.deviationCreditAuthority);

  factory DeviationsData.fromJson(Map<String, dynamic> json) =>
      _$DeviationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationsDataToJson(this);
}

@JsonSerializable()
class DeferralsData {
  @JsonKey(name: "referStatus")
  late String? referStatus;
  @JsonKey(name: "deviationCode")
  late String? deviationCode;
  @JsonKey(name: "deviationDescription")
  late String? deviationDescription;
  @JsonKey(name: "deviationAuthority")
  late String? deviationAuthority;
  @JsonKey(name: "docName")
  late String? docName;
  @JsonKey(name: "deferralTillDate")
  late String? deferralTillDate;
  DeferralsData(this.referStatus, this.deviationCode, this.deviationDescription,
      this.deviationAuthority, this.docName, this.deferralTillDate);

  factory DeferralsData.fromJson(Map<String, dynamic> json) =>
      _$DeferralsDataFromJson(json);

  Map<String, dynamic> toJson() => _$DeferralsDataToJson(this);
}

@JsonSerializable()
class ConditionsData {
  @JsonKey(name: "conditionKey")
  late String conditionKey;
  @JsonKey(name: "conditionValue")
  late String conditionValue;
  @JsonKey(name: "remarks")
  late String? remarks;
  @JsonKey(name: "docIdsMapping")
  late List<DeviationConditionsDocumentModel?>? docIdsMapping;

  ConditionsData(
      this.conditionKey, this.conditionValue, this.remarks, this.docIdsMapping);

  factory ConditionsData.fromJson(Map<String, dynamic> json) =>
      _$ConditionsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ConditionsDataToJson(this);
}

@JsonSerializable()
class PrimaryInsurerData {
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "gender")
  final String? gender;
  @JsonKey(name: "dob")
  final String? dob;
  @JsonKey(name: "relationship")
  final String? relationship;
  @JsonKey(name: "age")
  final int? age;

  PrimaryInsurerData(
      this.name, this.gender, this.dob, this.relationship, this.age);

  factory PrimaryInsurerData.fromJson(Map<String, dynamic> json) =>
      _$PrimaryInsurerDataFromJson(json);

  Map<String, dynamic> toJson() => _$PrimaryInsurerDataToJson(this);
}

@JsonSerializable()
class DeductionsChargesData {
  @JsonKey(name: "accountType")
  final String? accountType;
  @JsonKey(name: "closureAmount")
  final String? closureAmount;
  @JsonKey(name: "chargeTypes")
  final List<ChargesData>? chargesData;

  DeductionsChargesData(
      {this.accountType, this.chargesData, this.closureAmount});

  factory DeductionsChargesData.fromJson(Map<String, dynamic> json) =>
      _$DeductionsChargesDataFromJson(json);

  Map<String, dynamic> toJson() => _$DeductionsChargesDataToJson(this);
}

@JsonSerializable()
class ChargesData {
  @JsonKey(name: "chargeDescription")
  final String? chargeDescription;
  @JsonKey(name: "chargeAmount")
  final String? chargeAmount;

  ChargesData({
    this.chargeDescription,
    this.chargeAmount,
  });

  factory ChargesData.fromJson(Map<String, dynamic> json) =>
      _$ChargesDataFromJson(json);

  Map<String, dynamic> toJson() => _$ChargesDataToJson(this);
}
