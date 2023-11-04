import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "dedupe_details_resp.g.dart";

@JsonSerializable()
class DedupeDetailsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final DataResponse? data;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DedupeDetailsResp(
      {this.data,
      required this.status,
      this.errorCode = "",
      this.errorResponse});

  factory DedupeDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$DedupeDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$DedupeDetailsRespToJson(this);
}

@JsonSerializable()
class DataResponse {
  // @JsonKey(name: "stage")
  // late String? stage;

  @JsonKey(name: "result")
  final DataResult? result;

  // @JsonKey(name: "nextStage")
  // late String? nextStage;

  DataResponse({this.result});

  factory DataResponse.fromJson(Map<String, dynamic> json) =>
      _$DataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DataResponseToJson(this);
}

@JsonSerializable()
class DataResult {
  @JsonKey(name: "value")
  final dynamic value;

  DataResult({this.value});

  factory DataResult.fromJson(Map<String, dynamic> json) {
    // Check if the 'value' field is a List
    if (json["value"] is List) {
      final List<dynamic> valueList = json["value"];
      final bool isHaveCustomerDetails = valueList.every((item) {
        if (item is Map<String, dynamic>) {
          // Check if the object type inside the list is 'CustomerDetails'
          return item.containsKey("customerDetails");
        }
        return false;
      });

      if (isHaveCustomerDetails) {
        final List<CustomerDetails> customerDetailsList =
            valueList.map((item) => CustomerDetails.fromJson(item)).toList();
        return DataResult(value: customerDetailsList);
      }
    }
    return DataResult(value: []);
  }

  Map<String, dynamic> toJson() => _$DataResultToJson(this);
}

@JsonSerializable()
class CustomerDetails {
  @JsonKey(name: "entityName")
  String? entityName;

  @JsonKey(name: "entityType")
  String? entityType;

  @JsonKey(name: "fathersName")
  String? fathersName;

  @JsonKey(name: "mobileNumber")
  String? mobileNumber;

  @JsonKey(name: "customerId")
  String? customerId;

  @JsonKey(name: "clusterId")
  String? clusterId;

  @JsonKey(name: "dedupeType")
  String? dedupeType;

  @JsonKey(name: "matchType")
  String? matchType;

  @JsonKey(name: "delinquencyFlag")
  bool? delinquencyFlag;

  CustomerDetails(
      {required this.entityName,
      required this.entityType,
      required this.fathersName,
      required this.mobileNumber,
      required this.customerId,
      required this.clusterId,
      required this.dedupeType,
      required this.matchType,
      required this.delinquencyFlag});

  factory CustomerDetails.fromJson(Map<String, dynamic> json) =>
      _$CustomerDetailsFromJson(
          json["customerDetails"] as Map<String, dynamic>);

  Map<String, dynamic> toJson() => _$CustomerDetailsToJson(this);
}
