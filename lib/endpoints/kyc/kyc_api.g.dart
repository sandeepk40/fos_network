// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _KycApi implements KycApi {
  _KycApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<NsdlResp> getIDFYResponse({
    required String matchType,
    required KycVerifyReq leadDetailsMap,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'matchType': matchType};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(leadDetailsMap.toJson());
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<NsdlResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'kyc/api/v1/pan/verify',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = NsdlResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<PanResp> savePAN({required Map<String, dynamic> panDetails}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(panDetails);
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<PanResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'kyc/api/v1/pan/save',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = PanResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<NsdlResp> getNSDLResponse({
    required bool verify,
    required KycVerifyReq kycVerifyReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'verify': verify};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(kycVerifyReq.toJson());
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<NsdlResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'kyc/api/v1/pan',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = NsdlResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<NsdlResp> getNSDLResponseV2({
    required bool verify,
    required KycVerifyReq kycVerifyReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'verify': verify};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(kycVerifyReq.toJson());
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<NsdlResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'kyc/api/v2/pan',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = NsdlResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<OCRResp> getOCRResponse({required OCRReq ocrReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(ocrReq.toJson());
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<OCRResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'kyc/api/v1/documentScan',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = OCRResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<KYCResp> sendKycData(Map<String, dynamic> kycDetailsMap) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(kycDetailsMap);
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<KYCResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/mkyc',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = KYCResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<KycAcceptResp> sendEKycData(
      KycLoanApplicationReq eKycDetailsMap) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(eKycDetailsMap.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<KycAcceptResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/ekyc',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = KycAcceptResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetUploadedDocumentResp> getKYCDocument({required String path}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<GetUploadedDocumentResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '${path}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = GetUploadedDocumentResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<MaskedAadhaarResp> maskAadhaarDocument(
      {MaskAadhaarReq? maskAadhaarReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(maskAadhaarReq?.toJson() ?? <String, dynamic>{});
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<MaskedAadhaarResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'kyc/api/v1/documentMask',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = MaskedAadhaarResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<KycVerificationResponse> updateKYCVerificationStatus({
    required String applicationId,
    required String customerId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<KycVerificationResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'kyc/api/v1/${applicationId}/kycVerificationStatusUpdate/${customerId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = KycVerificationResponse.fromJson(_result.data!);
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
