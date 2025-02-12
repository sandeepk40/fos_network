// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'existing_customer_result_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element

class _ExistingCustomerResultApi implements ExistingCustomerResultApi {
  _ExistingCustomerResultApi(
    this._dio, {
    this.baseUrl,
    this.errorLogger,
  });

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<ExistingCustomerResultResp> getExitingCustomerResultData({
    required bool isApplicant,
    List<String>? customerId,
    String? engineNO,
    String? proofOfIdentity,
    String? registrationNo,
    String? proofOfAddress,
    String? vehicleSerialNo,
    String? chassisNO,
    String? mobileNo,
    String? contractNo,
    String? leadId,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'isApplicant': isApplicant,
      r'customerId[]': customerId,
      r'engineNO': engineNO,
      r'proofOfIdentity': proofOfIdentity,
      r'registrationNo': registrationNo,
      r'proofOfAddress': proofOfAddress,
      r'vehicleSerialNo': vehicleSerialNo,
      r'chassisNO': chassisNO,
      r'mobileNo': mobileNo,
      r'contractNo': contractNo,
      r'leadId': leadId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ExistingCustomerResultResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          'backoffice/api/v1/ecc/get-data',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ExistingCustomerResultResp _value;
    try {
      _value = ExistingCustomerResultResp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ExistingCustomerCheckSaveResp> saveNewExistingCustomerCheck(
      {required ExistingCustomerCheckSaveRequest
          newExistingCustomerCheckReq}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(newExistingCustomerCheckReq.toJson());
    final _options = _setStreamType<ExistingCustomerCheckSaveResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          'customer/api/v1/ecc/customer-card',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ExistingCustomerCheckSaveResp _value;
    try {
      _value = ExistingCustomerCheckSaveResp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ParentContractDetailResp> getParentContractDetails(
      {String? contractNo}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'contractNo': contractNo};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ParentContractDetailResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          'fos/api/v1/ecc/parent-contract-details',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ParentContractDetailResp _value;
    try {
      _value = ParentContractDetailResp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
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

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
