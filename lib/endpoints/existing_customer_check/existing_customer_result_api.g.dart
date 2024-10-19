// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'existing_customer_result_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _ExistingCustomerResultApi implements ExistingCustomerResultApi {
  _ExistingCustomerResultApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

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
  }) async {
    const _extra = <String, dynamic>{};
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
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ExistingCustomerResultResp>(Options(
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
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ExistingCustomerResultResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ExistingCustomerCheckSaveResp> saveNewExistingCustomerCheck(
      {required ExistingCustomerCheckSaveRequest
          newExistingCustomerCheckReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(newExistingCustomerCheckReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ExistingCustomerCheckSaveResp>(Options(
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
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ExistingCustomerCheckSaveResp.fromJson(_result.data!);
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
