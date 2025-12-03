import "package:json_annotation/json_annotation.dart";

part "name_match_resp.g.dart";

@JsonSerializable()
class NameMatchResp {
  final String? matchPercentage;

  @JsonKey(name: "isMatched")
  final bool? isMatched;

  @JsonKey(name: "consentName")
  final String? consentName;

  @JsonKey(name: "ekycName")
  final String? ekycName;

  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "message")
  final String? message;

  NameMatchResp({
    this.matchPercentage,
    this.isMatched,
    this.consentName,
    this.ekycName,
    this.status,
    this.message,
  });

  static double? _parseMatchPercentage(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value);
    }
    return null;
  }

  factory NameMatchResp.fromJson(Map<String, dynamic> json) {
    // Handle the nested data structure from the API
    String? matchPercentage;
    if (json['data'] != null && json['data'] is Map<String, dynamic>) {
      final dataMap = json['data'] as Map<String, dynamic>;
      matchPercentage = dataMap['strength']?.toString();
    }

    return NameMatchResp(
      matchPercentage: matchPercentage,
      isMatched: json['isMatched'] as bool?,
      consentName: json['consentName'] as String?,
      ekycName: json['ekycName'] as String?,
      status: json['status'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() => _$NameMatchRespToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NameMatchResp &&
          runtimeType == other.runtimeType &&
          matchPercentage == other.matchPercentage &&
          isMatched == other.isMatched &&
          consentName == other.consentName &&
          ekycName == other.ekycName &&
          status == other.status &&
          message == other.message;

  @override
  int get hashCode =>
      matchPercentage.hashCode ^
      isMatched.hashCode ^
      consentName.hashCode ^
      ekycName.hashCode ^
      status.hashCode ^
      message.hashCode;
}
