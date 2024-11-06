import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "cpc_remarks_resp.g.dart";

@JsonSerializable()
class CPCRemarksResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late CPCResponseData? data;

  CPCRemarksResp(
      {required this.status,
      this.errorCode,
      this.errorResponse,
      required this.data});

  factory CPCRemarksResp.fromJson(Map<String, dynamic> json) =>
      _$CPCRemarksRespFromJson(json);

  Map<String, dynamic> toJson() => _$CPCRemarksRespToJson(this);
}

@JsonSerializable()
class CPCResponseData {
  @JsonKey(name: "cpcRemarks")
  final List<CPCRemarks> cpcRemarks;

  @JsonKey(name: "date")
  late String date;

  CPCResponseData({required this.cpcRemarks, required this.date});

  factory CPCResponseData.fromJson(Map<String, dynamic> json) =>
      _$CPCResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$CPCResponseDataToJson(this);
}

@JsonSerializable()
class CPCRemarks {
  @JsonKey(name: "customerId")
  final String customerId;

  @JsonKey(name: "firstName")
  final String? firstName;

  @JsonKey(name: "lastName")
  final String? lastName;

  @JsonKey(name: "middleName")
  final String? middleName;

  @JsonKey(name: "customerType")
  final String? customerType;

  @JsonKey(name: "count")
  final int? count;

  @JsonKey(name: "postSanction")
  late Map<String, List<String?>>? postSanction;

  @JsonKey(name: "dedupe")
  late List<String> dedupe;

  CPCRemarks(
      {required this.postSanction,
      required this.dedupe,
      required this.customerId,
      this.count,
      this.customerType,
      this.firstName,
      this.lastName,
      this.middleName});

  factory CPCRemarks.fromJson(Map<String, dynamic> json) =>
      _$CPCRemarksFromJson(json);

  Map<String, dynamic> toJson() => _$CPCRemarksToJson(this);
}

@JsonSerializable()
class UWCommentsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late UWCommentsData? data;

  UWCommentsResp(
      {required this.status, this.errorResponse, required this.data});

  factory UWCommentsResp.fromJson(Map<String, dynamic> json) =>
      _$UWCommentsRespFromJson(json);

  Map<String, dynamic> toJson() => _$UWCommentsRespToJson(this);
}

@JsonSerializable()
class UWCommentsData {
  @JsonKey(name: "underwriterComments")
  late List<String> underwriterComments;

  UWCommentsData({required this.underwriterComments});

  factory UWCommentsData.fromJson(Map<String, dynamic> json) =>
      _$UWCommentsDataFromJson(json);

  Map<String, dynamic> toJson() => _$UWCommentsDataToJson(this);
}
