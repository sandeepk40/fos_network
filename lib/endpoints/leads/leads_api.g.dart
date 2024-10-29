// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leads_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _LeadsApi implements LeadsApi {
  _LeadsApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApplicationsResp> fetchApplicationLists() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<ApplicationsResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/leads',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApplicationsResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LeadResp> serverDrivenConsent({
    required String leadId,
    required String applicantType,
    required bool isMahindraStaffDeclarationFeatureEnabled,
    bool? isNewCoAppGuarantor,
    bool? qde1aEnabled,
    required String applicantId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'applicantType': applicantType,
      r'isMahindraStaffDeclarationFeatureEnabled':
          isMahindraStaffDeclarationFeatureEnabled,
      r'isNewCoAppGuarantor': isNewCoAppGuarantor,
      r'qde1aEnabled': qde1aEnabled,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<LeadResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v2/sdui/leads/${leadId}/applicants/${applicantId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = LeadResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<RegistrationResp> registerDevice(
      RegistrationReq registrationReq) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(registrationReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<RegistrationResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/device',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = RegistrationResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<WithdrawResp> withdraw(
    String leadId,
    WithdrawReq withdrawReq,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(withdrawReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<WithdrawResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/leads/${leadId}/withdraw',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = WithdrawResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AccordionSaveResp> saveAccordion({
    required String path,
    required Map<String, dynamic> accordionDetailsMap,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(accordionDetailsMap);
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<AccordionSaveResp>(Options(
      method: 'POST',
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
    final value = AccordionSaveResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CreateCustomerResp> createSecondaryApplicant({
    required String leadId,
    required CreateCustomerReq customerReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(customerReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<CreateCustomerResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'lead/api/v1/leads/${leadId}/applicants',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = CreateCustomerResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DeleteCustomerResp> deleteSecondaryApplicant({
    required String leadId,
    required String applicantId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<DeleteCustomerResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/leads/${leadId}/applicants/${applicantId}/delete',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DeleteCustomerResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DedupeDetailsRespV2> getDedubeDetails(
      {required String customerId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DedupeDetailsRespV2>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/bre/dedupe/${customerId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DedupeDetailsRespV2.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AssetDetailsResp> saveAssetDetails(
    String applicationId,
    AssetDetailsReq assetDetailsReq,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(assetDetailsReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<AssetDetailsResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v1/application/${applicationId}/asset',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = AssetDetailsResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SanctionDetailsResp> sendSanctionDetails({
    required String leadId,
    required Map<String, dynamic> sanctionDetailsMap,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(sanctionDetailsMap);
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<SanctionDetailsResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'api/v1/l2d/sanction/${leadId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = SanctionDetailsResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DocumentGetResp> getDocumentFromURL({required String path}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<DocumentGetResp>(Options(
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
    final value = DocumentGetResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CustomerDetailsResp> getCustomerDetails(
      {required String customerId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<CustomerDetailsResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'customer/api/v1/customers/${customerId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = CustomerDetailsResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AddressVerificationResp> verifyCustomerAddress({
    required String customerId,
    required CpvReqModel customerDetailsMap,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(customerDetailsMap.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<AddressVerificationResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/customer/${customerId}/cpv',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = AddressVerificationResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LoanStatusResponse> getLoanStageStatus(
      {required String applicationId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<LoanStatusResponse>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v1/applications/${applicationId}/status',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = LoanStatusResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ExecuteBreOfferResp> executeBre({
    required String applicationId,
    required String offerId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'applicationId': applicationId,
      r'offerId': offerId,
    };
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ExecuteBreOfferResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'offer/api/v1/executeBre',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ExecuteBreOfferResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<RCLimitStatusResponse> getRCLimitStatus(
      {required RCLimitStatusRequest rcLimitStatusRequest}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(rcLimitStatusRequest.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<RCLimitStatusResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/rcLimit',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = RCLimitStatusResponse.fromJson(_result.data!);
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
