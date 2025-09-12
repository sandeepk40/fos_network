import "package:json_annotation/json_annotation.dart";

part "mandatory_docs_upload_status_req.g.dart";

@JsonSerializable()
class MandatoryDocsUploadStatusReq {
  @JsonKey(name: "applicationId")
  final String applicationId;

  @JsonKey(name: "verticalCode")
  final String? verticalCode;

  @JsonKey(name: "contractType")
  final String? contractType;

  @JsonKey(name: "assetSegment")
  final String? assetSegment;
  
  @JsonKey(name: "customerData")
  final List<CustomerDetailsReq>? customerData;

  MandatoryDocsUploadStatusReq({
    required this.applicationId,
    required this.verticalCode,
    required this.contractType,
    required this.customerData,
    required this.assetSegment,
  });

  factory MandatoryDocsUploadStatusReq.fromJson(Map<String, dynamic> json) =>
      _$MandatoryDocsUploadStatusReqFromJson(json);

  Map<String, dynamic> toJson() => _$MandatoryDocsUploadStatusReqToJson(this);
}

@JsonSerializable()
class CustomerDetailsReq {
  @JsonKey(name: "customerId")
  late String? customerId;

  @JsonKey(name: "applicantId")
  late String? applicantId;

  @JsonKey(name: "customerType")
  late String? customerType;

  CustomerDetailsReq({this.customerId, this.applicantId, this.customerType});

  factory CustomerDetailsReq.fromJson(Map<String, dynamic> json) =>
      _$CustomerDetailsReqFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerDetailsReqToJson(this);
}
