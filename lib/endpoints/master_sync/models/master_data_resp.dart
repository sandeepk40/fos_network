import "package:json_annotation/json_annotation.dart";

part "master_data_resp.g.dart";

@JsonSerializable()
class DealerMasterModel {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late List<DealerMaster> data;

  @JsonKey(name: "nextPage")
  late String nextPage;

  DealerMasterModel({
    required this.status,
    required this.data,
    required this.nextPage,
  });

  factory DealerMasterModel.fromJson(Map<String, dynamic> json) =>
      _$DealerMasterModelFromJson(json);

  Map<String, dynamic> toJson() => _$DealerMasterModelToJson(this);
}

@JsonSerializable()
class DealerMaster {
  @JsonKey(name: "dealerName")
  late String name;

  @JsonKey(name: "dealerCode")
  late String code;

  @JsonKey(name: "branchName")
  late String location;

  DealerMaster(
      {required this.name, required this.code, required this.location});

  factory DealerMaster.fromJson(Map<String, dynamic> json) =>
      _$DealerMasterFromJson(json);

  Map<String, dynamic> toJson() => _$DealerMasterToJson(this);
}

@JsonSerializable()
class AssetMasterModel {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late List<AssetMaster> data;

  @JsonKey(name: "nextPage")
  late String nextPage;

  AssetMasterModel({
    required this.status,
    required this.data,
    required this.nextPage,
  });

  factory AssetMasterModel.fromJson(Map<String, dynamic> json) =>
      _$AssetMasterModelFromJson(json);

  Map<String, dynamic> toJson() => _$AssetMasterModelToJson(this);
}

@JsonSerializable()
class AssetMaster {
  @JsonKey(name: "name")
  late String? name;

  @JsonKey(name: "code")
  late String? code;

  @JsonKey(name: "cost")
  late double? cost;

 @JsonKey(name: "isActive")
  late bool? isActive;

  AssetMaster({
    required this.name,
    required this.code,
    required this.cost,
    required this.isActive,
  });

  factory AssetMaster.fromJson(Map<String, dynamic> json) =>
      _$AssetMasterFromJson(json);

  Map<String, dynamic> toJson() => _$AssetMasterToJson(this);
}

@JsonSerializable()
class ZipcodeMaster {
  @JsonKey(name: "placename")
  late String placename;

  @JsonKey(name: "zipcode")
  late int zipcode;

  @JsonKey(name: "city")
  late int city;

  @JsonKey(name: "state")
  late int state;

  ZipcodeMaster(
      {required this.placename,
      required this.zipcode,
      required this.city,
      required this.state});

  factory ZipcodeMaster.fromJson(Map<String, dynamic> json) =>
      _$ZipcodeMasterFromJson(json);

  Map<String, dynamic> toJson() => _$ZipcodeMasterToJson(this);
}

@JsonSerializable()
class DistrictMaster {
  @JsonKey(name: "abbreviation")
  late String abbreviation;

  @JsonKey(name: "code")
  late int code;

  @JsonKey(name: "name")
  late String name;

  DistrictMaster(
      {required this.abbreviation, required this.code, required this.name});

  factory DistrictMaster.fromJson(Map<String, dynamic> json) =>
      _$DistrictMasterFromJson(json);

  Map<String, dynamic> toJson() => _$DistrictMasterToJson(this);
}
