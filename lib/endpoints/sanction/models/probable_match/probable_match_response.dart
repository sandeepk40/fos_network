import "dart:core";

import "package:json_annotation/json_annotation.dart";

part "probable_match_response.g.dart";

@JsonSerializable()
class ProbableMatch {
  @JsonKey(name: "matchCount")
  final String? matchCount;
  @JsonKey(name: "matchType")
  final String? matchType;
  @JsonKey(name: "customerName")
  final String? customerName;
  @JsonKey(name: "customerId")
  final String? customerId;
  @JsonKey(name: "customerType")
  final String? customerType;
  @JsonKey(name: "applicationId")
  final String? applicationId;
  @JsonKey(name: "fatherName")
  final String? fatherName;
  @JsonKey(name: "dob")
  final String? dob;
  @JsonKey(name: "pan")
  final String? pan;
  @JsonKey(name: "permanentAddress")
  final String? permanentAddress;
  @JsonKey(name: "communicationAddress")
  final String? communicationAddress;
  @JsonKey(name: "comment")
  String? comment;
  @JsonKey(name: "mergedUcicId")
  String? mergedUcicId;
  @JsonKey(name: "dedupeMatches")
  final List<DedupeMatch> dedupeMatches;
  @JsonKey(name: "phoneDistinctUcicCount")
  String? phoneDistinctUcicCount;
  @JsonKey(name: "phoneDistinctUcics")
  String? phoneDistinctUcics;

  ProbableMatch(
      this.matchCount,
      this.matchType,
      this.customerName,
      this.customerId,
      this.customerType,
      this.applicationId,
      this.fatherName,
      this.dob,
      this.pan,
      this.permanentAddress,
      this.communicationAddress,
      this.comment,
      this.dedupeMatches);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProbableMatch &&
          runtimeType == other.runtimeType &&
          matchCount == other.matchCount &&
          matchType == other.matchType &&
          customerName == other.customerName &&
          fatherName == other.fatherName &&
          customerId == other.customerId &&
          customerType == other.customerType &&
          dob == other.dob &&
          pan == other.pan &&
          permanentAddress == other.permanentAddress &&
          communicationAddress == other.communicationAddress &&
          dedupeMatches == other.dedupeMatches &&
          comment == other.comment &&
          mergedUcicId == other.mergedUcicId &&
          applicationId == other.applicationId;

  @override
  int get hashCode =>
      matchCount.hashCode ^
      matchType.hashCode ^
      customerName.hashCode ^
      customerId.hashCode ^
      customerType.hashCode ^
      fatherName.hashCode ^
      dob.hashCode ^
      pan.hashCode ^
      dob.hashCode ^
      permanentAddress.hashCode ^
      dedupeMatches.hashCode ^
      applicationId.hashCode ^
      comment.hashCode ^
      mergedUcicId.hashCode ^
      communicationAddress.hashCode;

  factory ProbableMatch.fromJson(Map<String, dynamic> json) =>
      _$ProbableMatchFromJson(json);

  Map<String, dynamic> toJson() => _$ProbableMatchToJson(this);
}

@JsonSerializable()
class DedupeMatch {
  @JsonKey(name: "id")
  final String? id;
  @JsonKey(name: "entityName")
  final String? entityName;
  @JsonKey(name: "entityType")
  final String? entityType;
  @JsonKey(name: "clusterId")
  final String? clusterId;
  @JsonKey(name: "fatherName")
  final String? fatherName;
  @JsonKey(name: "dob")
  final String? dob;
  @JsonKey(name: "matchType")
  final String? matchType;
  @JsonKey(name: "contractNumber")
  final String? contractNumber;
  @JsonKey(name: "customerId")
  final String? customerId;
  @JsonKey(name: "pan")
  final String? pan;
  @JsonKey(name: "permanentAddress")
  final String? permanentAddress;
  @JsonKey(name: "numberOfCustomerMatch")
  final String? numberOfCustomerMatch;
  @JsonKey(name: "totalMatchCount")
  final String? totalMatchCount;
  @JsonKey(name: "delinquencyFlag")
  final bool delinquencyFlag;
  @JsonKey(name: "dedupeType")
  final String? dedupeType;
  @JsonKey(name: "selected")
  final bool? selected;
  @JsonKey(name: "exposure")
  final List<Exposure>? exposure;
  @JsonKey(name: "riskAlert")
  final String? riskAlert;

  DedupeMatch(
      this.id,
      this.entityName,
      this.entityType,
      this.clusterId,
      this.fatherName,
      this.dob,
      this.matchType,
      this.contractNumber,
      this.customerId,
      this.pan,
      this.permanentAddress,
      this.numberOfCustomerMatch,
      this.totalMatchCount,
      this.delinquencyFlag,
      this.exposure,
      this.selected,
      this.dedupeType,
      this.riskAlert);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DedupeMatch &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          entityName == other.entityName &&
          entityType == other.entityType &&
          clusterId == other.clusterId &&
          fatherName == other.fatherName &&
          dob == other.dob &&
          pan == other.pan &&
          customerId == other.customerId &&
          totalMatchCount == other.totalMatchCount &&
          numberOfCustomerMatch == other.numberOfCustomerMatch &&
          permanentAddress == other.permanentAddress &&
          contractNumber == other.contractNumber &&
          selected == other.selected &&
          exposure == other.exposure &&
          matchType == other.matchType;

  @override
  int get hashCode =>
      id.hashCode ^
      fatherName.hashCode ^
      clusterId.hashCode ^
      entityType.hashCode ^
      entityName.hashCode ^
      delinquencyFlag.hashCode ^
      selected.hashCode ^
      dedupeType.hashCode ^
      dob.hashCode ^
      pan.hashCode ^
      matchType.hashCode ^
      contractNumber.hashCode ^
      numberOfCustomerMatch.hashCode ^
      totalMatchCount.hashCode ^
      exposure.hashCode ^
      permanentAddress.hashCode;

  factory DedupeMatch.fromJson(Map<String, dynamic> json) =>
      _$DedupeMatchFromJson(json);

  Map<String, dynamic> toJson() => _$DedupeMatchToJson(this);
}

@JsonSerializable()
class Exposure {
  @JsonKey(name: "branch")
  final String? branch;
  @JsonKey(name: "state")
  final String? state;
  @JsonKey(name: "npa")
  final String? npa;
  @JsonKey(name: "contractStatus")
  final String? contractStatus;
  @JsonKey(name: "totalReceivable")
  final String? totalReceivable;
  @JsonKey(name: "outstandingAmount")
  final String? outstandingAmount;
  @JsonKey(name: "ageing")
  final String? ageing;
  @JsonKey(name: "maxAge")
  final String? maxAge;
  @JsonKey(name: "tenure")
  final String? tenure;
  @JsonKey(name: "contractNumber")
  final String? contractNumber;
  @JsonKey(name: "regionName")
  final String? regionName;

  Exposure(
      this.branch,
      this.state,
      this.npa,
      this.contractStatus,
      this.totalReceivable,
      this.outstandingAmount,
      this.ageing,
      this.maxAge,
      this.contractNumber,
      this.tenure,
      this.regionName);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Exposure &&
          runtimeType == other.runtimeType &&
          branch == other.branch &&
          state == other.state &&
          npa == other.npa &&
          contractStatus == other.contractStatus &&
          outstandingAmount == other.outstandingAmount &&
          totalReceivable == other.totalReceivable &&
          maxAge == other.maxAge &&
          tenure == other.tenure &&
          ageing == other.ageing &&
          regionName == other.regionName;

  @override
  int get hashCode =>
      branch.hashCode ^
      state.hashCode ^
      npa.hashCode ^
      totalReceivable.hashCode ^
      outstandingAmount.hashCode ^
      ageing.hashCode ^
      maxAge.hashCode ^
      tenure.hashCode ^
      contractStatus.hashCode ^
      regionName.hashCode;

  factory Exposure.fromJson(Map<String, dynamic> json) =>
      _$ExposureFromJson(json);

  Map<String, dynamic> toJson() => _$ExposureToJson(this);
}

@JsonSerializable()
class DedupeDetailRespData {
  @JsonKey(name: "applicationId")
  final String? applicationId;
  @JsonKey(name: "applicationStatus")
  final String? applicationStatus;
  @JsonKey(name: "applicationStage")
  final String? applicationStage;
  @JsonKey(name: "customerStatusResponses")
  List<CustomerStatusResponse>? customerStatusResponse;

  DedupeDetailRespData(
    this.applicationId,
    this.applicationStatus,
    this.applicationStage,
    this.customerStatusResponse,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DedupeDetailRespData &&
          runtimeType == other.runtimeType &&
          applicationId == other.applicationId &&
          applicationStatus == other.applicationStatus &&
          applicationStage == other.applicationStage &&
          customerStatusResponse == other.customerStatusResponse;

  @override
  int get hashCode =>
      applicationId.hashCode ^
      applicationStatus.hashCode ^
      applicationStage.hashCode ^
      customerStatusResponse.hashCode;

  factory DedupeDetailRespData.fromJson(Map<String, dynamic> json) =>
      _$DedupeDetailRespDataFromJson(json);

  Map<String, dynamic> toJson() => _$DedupeDetailRespDataToJson(this);
}

@JsonSerializable()
class CustomerStatusResponse {
  @JsonKey(name: "leadId")
  final String? leadId;

  @JsonKey(name: "applicantId")
  final String? applicantId;

  @JsonKey(name: "customerId")
  final String? customerId;

  @JsonKey(name: "customerStatus")
  final String? customerStatus;

  @JsonKey(name: "customerType")
  final String? customerType;

  CustomerStatusResponse(this.leadId, this.applicantId, this.customerId,
      this.customerStatus, this.customerType);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CustomerStatusResponse &&
          runtimeType == other.runtimeType &&
          leadId == other.leadId &&
          applicantId == other.applicantId &&
          customerId == other.customerId &&
          customerStatus == other.customerStatus &&
          customerType == other.customerType;

  @override
  int get hashCode =>
      leadId.hashCode ^
      applicantId.hashCode ^
      customerId.hashCode ^
      customerStatus.hashCode ^
      customerType.hashCode;

  factory CustomerStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerStatusResponseToJson(this);
}
