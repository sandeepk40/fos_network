import "dart:core";

import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "probable_match_response.g.dart";

@JsonSerializable()
class ProbableMatchResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final ProbableMatch? data;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProbableMatchResp &&
          runtimeType == other.runtimeType &&
          data == other.data &&
          errorCode == other.errorCode &&
          errorResponse == other.errorResponse &&
          status == other.status;

  @override
  int get hashCode => data.hashCode ^ errorResponse.hashCode ^ status.hashCode;

  ProbableMatchResp(
      {this.data,
      required this.status,
      this.errorCode = "",
      this.errorResponse});

  factory ProbableMatchResp.fromJson(Map<String, dynamic> json) =>
      _$ProbableMatchRespFromJson(json);

  Map<String, dynamic> toJson() => _$ProbableMatchRespToJson(this);
}

@JsonSerializable()
class ProbableMatch {
  @JsonKey(name: "matchCount")
  final String? matchCount;
  @JsonKey(name: "customerName")
  final String? customerName;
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
  @JsonKey(name: "dedupeMatches")
  final List<DedupeMatch> dedupeMatches;

  ProbableMatch(
      this.matchCount,
      this.customerName,
      this.applicationId,
      this.fatherName,
      this.dob,
      this.pan,
      this.permanentAddress,
      this.communicationAddress,
      this.dedupeMatches);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProbableMatch &&
          runtimeType == other.runtimeType &&
          matchCount == other.matchCount &&
          customerName == other.customerName &&
          fatherName == other.fatherName &&
          dob == other.dob &&
          pan == other.pan &&
          permanentAddress == other.permanentAddress &&
          communicationAddress == other.communicationAddress &&
          dedupeMatches == other.dedupeMatches &&
          applicationId == other.applicationId;

  @override
  int get hashCode =>
      matchCount.hashCode ^
      customerName.hashCode ^
      fatherName.hashCode ^
      dob.hashCode ^
      pan.hashCode ^
      dob.hashCode ^
      permanentAddress.hashCode ^
      dedupeMatches.hashCode ^
      applicationId.hashCode ^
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
  @JsonKey(name: "maxAgeTenure")
  final String? maxAgeTenure;
  @JsonKey(name: "delinquencyFlag")
  final bool delinquencyFlag;
  @JsonKey(name: "dedupeType")
  final String? dedupeType;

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
      this.branch,
      this.state,
      this.npa,
      this.contractStatus,
      this.totalReceivable,
      this.outstandingAmount,
      this.ageing,
      this.maxAgeTenure,
      this.delinquencyFlag,
      this.dedupeType);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DedupeMatch &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          branch == other.branch &&
          state == other.state &&
          npa == other.npa &&
          contractStatus == other.contractStatus &&
          dedupeType == other.dedupeType &&
          ageing == other.ageing &&
          delinquencyFlag == other.delinquencyFlag &&
          maxAgeTenure == other.maxAgeTenure &&
          totalReceivable == other.totalReceivable &&
          outstandingAmount == other.outstandingAmount &&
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
          matchType == other.matchType;

  @override
  int get hashCode =>
      id.hashCode ^
      branch.hashCode ^
      fatherName.hashCode ^
      npa.hashCode ^
      contractStatus.hashCode ^
      maxAgeTenure.hashCode ^
      clusterId.hashCode ^
      entityType.hashCode ^
      entityName.hashCode ^
      outstandingAmount.hashCode ^
      totalReceivable.hashCode ^
      delinquencyFlag.hashCode ^
      ageing.hashCode ^
      dedupeType.hashCode ^
      state.hashCode ^
      dob.hashCode ^
      pan.hashCode ^
      matchType.hashCode ^
      contractNumber.hashCode ^
      numberOfCustomerMatch.hashCode ^
      totalMatchCount.hashCode ^
      permanentAddress.hashCode;

  factory DedupeMatch.fromJson(Map<String, dynamic> json) =>
      _$DedupeMatchFromJson(json);

  Map<String, dynamic> toJson() => _$DedupeMatchToJson(this);
}
