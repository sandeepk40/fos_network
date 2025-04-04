import "package:json_annotation/json_annotation.dart";

part "master_sync_request_params.g.dart";

@JsonSerializable()
class MasterSyncRequestParams {
  @JsonKey(name: "verticalCode")
  late String? verticalCode;

  @JsonKey(name: "branchCode")
  List<String>? branchCode;

  @JsonKey(name: "syncDynamicMaster")
  bool syncDynamicMaster;


  MasterSyncRequestParams({required this.verticalCode, this.branchCode, this.syncDynamicMaster = true});

  factory MasterSyncRequestParams.fromJson(Map<String, dynamic> json) =>
      _$MasterSyncRequestParamsFromJson(json);

  Map<String, dynamic> toJson() => _$MasterSyncRequestParamsToJson(this);
}
