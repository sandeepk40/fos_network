


import "package:json_annotation/json_annotation.dart";

part "tvr_remarks_resp.g.dart";


@JsonSerializable()
class TVRRemarksResp {
  @JsonKey(name: "status")
  late String status;


  @JsonKey(name: "data")
  late TVRResponseData data;

  TVRRemarksResp(
      {required this.status,
      required this.data});

  factory TVRRemarksResp.fromJson(Map<String, dynamic> json) =>
      _$TVRRemarksRespFromJson(json);

  Map<String, dynamic> toJson() => _$TVRRemarksRespToJson(this);
}

@JsonSerializable()
class TVRResponseData {
  @JsonKey(name: "tvrRemarks")
  late List<TVRRemarks> tvrRemarks;

  @JsonKey(name: "date")
  late String date;


  TVRResponseData({required this.tvrRemarks, required this.date});

  factory TVRResponseData.fromJson(Map<String, dynamic> json) =>
      _$TVRResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$TVRResponseDataToJson(this);
}

@JsonSerializable()
class TVRRemarks {
  @JsonKey(name: "notVerified")
  late List<String> notVerified;

  @JsonKey(name: "applicantId")
  late String applicantId;

  TVRRemarks({required this.notVerified, required this.applicantId});

  factory TVRRemarks.fromJson(Map<String, dynamic> json) =>
      _$TVRRemarksFromJson(json);

  Map<String, dynamic> toJson() => _$TVRRemarksToJson(this);
}
