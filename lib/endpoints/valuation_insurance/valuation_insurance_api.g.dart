// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'valuation_insurance_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _ValuationInsuranceApi implements ValuationInsuranceApi {
  _ValuationInsuranceApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ValuationInsuranceSDUIResp> getValuationInsuranceForm({
    required String applicationId,
    required String leadId,
    required String userId,
    required String dealerType,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ValuationInsuranceSDUIResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v2/sdui/valuation-insurance/${applicationId}/lead/${leadId}/userId/${userId}/dealerType/${dealerType}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ValuationInsuranceSDUIResp.fromJson(_result.data!);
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
              'document/api/v2/documents?leadId=${leadId}&applicationNo=${applicationId}&customerId=${customerId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DocumentCheckListResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SubmitValuationInsuranceResp> completeValuationInsurance({
    required String applicationId,
    required Map<String, dynamic> valuationInsuranceDetailsMap,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(valuationInsuranceDetailsMap);
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<SubmitValuationInsuranceResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v2/valuation-insurance/${applicationId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = SubmitValuationInsuranceResp.fromJson(_result.data!);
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
