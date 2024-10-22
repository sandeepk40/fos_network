// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cpv_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _CpvApi implements CpvApi {
  _CpvApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<CpvWavierResponse> getCpcWavierStatus({String? applicationId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<CpvWavierResponse>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/applications/${applicationId}/cpv',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = CpvWavierResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LeadPrimaryStages> getCpvForm({
    required String applicationId,
    required String cpvId,
    required bool isCpvFeatureEnabled,
    required String customerId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'cpvReferenceEnabled': isCpvFeatureEnabled,
      r'customerId': customerId,
    };
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<LeadPrimaryStages>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/sdui/application/${applicationId}/cpv/${cpvId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = LeadPrimaryStages.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DocumentCheckListResponse> fetchDocumentCheckList({
    required String leadId,
    required String applicationId,
    required String customerId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DocumentCheckListResponse>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'document/api/v1/documents?leadId=${leadId}&applicationNo=${applicationId}&customerId=${customerId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DocumentCheckListResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SubmitCpvResp> completeCpv({
    required String cpvId,
    required String status,
    required Map<String, dynamic> body,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body);
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<SubmitCpvResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/cpv/${cpvId}/status/${status}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = SubmitCpvResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<FetchLocationDistanceResponse> fetchLocationDistance({
    required String cpvId,
    required Map<String, dynamic> addressDetailsMap,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(addressDetailsMap);
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<FetchLocationDistanceResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'customer/api/v1/cpv/${cpvId}/distance',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = FetchLocationDistanceResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<MfResponse> beRaisedDeviations(
      {required Map<String, dynamic> beDeviationRequest}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(beDeviationRequest);
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<MfResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'backoffice/api/v1/beRaisedDeviations',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = MfResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<MfResponse> pushVisitData({
    required Map<String, dynamic> pushVisitData,
    required String applicationId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'applicationId': applicationId};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(pushVisitData);
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<MfResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'customer/api/v1/customers/pushVisitData',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = MfResponse.fromJson(_result.data!);
    return value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }
}
