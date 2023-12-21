import "package:json_annotation/json_annotation.dart";

part "execute_bre_req.g.dart";

@JsonSerializable()
class ExecuteBreReq {
  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "offerId")
  late String? offerId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ExecuteBreReq &&
              runtimeType == other.runtimeType &&
              applicationId == other.applicationId &&
              offerId == other.offerId;

  @override
  int get hashCode => applicationId.hashCode ^ offerId.hashCode;

  //Added this to check contents in test

  ExecuteBreReq(
      {required this.applicationId, required this.offerId});

  factory ExecuteBreReq.fromJson(Map<String, dynamic> json) =>
      _$ExecuteBreReqFromJson(json);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      "applicationId": applicationId,
      "offerId": offerId,
    };

    return data;
  }
}