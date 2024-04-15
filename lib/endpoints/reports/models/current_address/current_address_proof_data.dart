import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";
import "current_address_proof_details.dart";

part "current_address_proof_data.g.dart";

@JsonSerializable()
class CurrentAddressProofData {
  CurrentAddressProofData({
    required this.idfyResponse,
  });

  @JsonKey(name: "idfyResponse")
  final CurrentAddressProofDetails? idfyResponse;

  factory CurrentAddressProofData.fromJson(Map<String, dynamic> json) {
    return _$CurrentAddressProofDataFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CurrentAddressProofDataToJson(this);
  }
}
