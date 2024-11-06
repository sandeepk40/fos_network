import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "reports_resp.g.dart";

@JsonSerializable()
class ReportsResp {
  ReportsResp({
    required this.status,
    required this.data,
    this.errorResponse,
  });
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final List<IndividualEntityReport>? data;


  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;


  ReportsResp copyWith({
    required String status,
    List<IndividualEntityReport>? data,
    ErrorResponse? errorResponse,
  }) {
    return ReportsResp(
      status: status,
      data: data,
      errorResponse: errorResponse,
    );
  }

  factory ReportsResp.fromJson(Map<String, dynamic> json) =>
      _$ReportsRespFromJson(json);
}

@JsonSerializable()
class IndividualEntityReport {
  IndividualEntityReport({
    required this.name,
    required this.customerId,
    required this.reports,
  });

  final String? name;
  static const String nameKey = "name";

  final String? customerId;
  static const String customerIdKey = "customerId";

  final List<ReportData>? reports;
  static const String reportsKey = "reports";

  IndividualEntityReport copyWith({
    String? name,
    String? customerId,
    List<ReportData>? reports,
  }) {
    return IndividualEntityReport(
      name: name ?? this.name,
      customerId: customerId ?? this.customerId,
      reports: reports ?? this.reports,
    );
  }

  factory IndividualEntityReport.fromJson(Map<String, dynamic> json) =>
      _$IndividualEntityReportFromJson(json);
}

@JsonSerializable()
class ReportData {
  ReportData({
    required this.reportType,
    required this.title,
    required this.availableStatus,
    required this.contentType,
    required this.url,
  });

  final String? reportType;
  static const String reportTypeKey = "reportType";

  final String? title;
  static const String titleKey = "title";

  final bool? availableStatus;
  static const String availableStatusKey = "availableStatus";

  final String? contentType;
  static const String contentTypeKey = "contentType";

  final String? url;
  static const String urlKey = "url";

  ReportData copyWith({
    String? reportType,
    String? title,
    bool? availableStatus,
    String? contentType,
    String? url,
  }) {
    return ReportData(
      reportType: reportType ?? this.reportType,
      title: title ?? this.title,
      availableStatus: availableStatus ?? this.availableStatus,
      contentType: contentType ?? this.contentType,
      url: url ?? this.url,
    );
  }

  factory ReportData.fromJson(Map<String, dynamic> json) =>
      _$ReportDataFromJson(json);
}
