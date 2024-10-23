import "package:json_annotation/json_annotation.dart";

part 'vehicle_dedupe_api_req.g.dart';

@JsonSerializable()
class VehicleDedupeApiReq{

  late String? registrationNo;

  VehicleDedupeApiReq({required this.registrationNo});

  factory VehicleDedupeApiReq.fromJson(Map<String, dynamic> json) => _$VehicleDedupeApiReqFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDedupeApiReqToJson(this);
}