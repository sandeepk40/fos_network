import "dart:core";

import "package:json_annotation/json_annotation.dart";

part "probable_match_response.g.dart";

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
  @JsonKey(name: "comment")
  String? comment;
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
      this.comment,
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
          comment == other.comment &&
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
      comment.hashCode ^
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
  @JsonKey(name: "isSelected")
  final bool? isSelected;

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
      this.isSelected,
      this.dedupeType);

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
          isSelected == other.isSelected &&
          matchType == other.matchType;

  @override
  int get hashCode =>
      id.hashCode ^
      fatherName.hashCode ^
      clusterId.hashCode ^
      entityType.hashCode ^
      entityName.hashCode ^
      delinquencyFlag.hashCode ^
      isSelected.hashCode ^
      dedupeType.hashCode ^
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
