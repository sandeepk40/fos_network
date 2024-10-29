// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sanction_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _SanctionApi implements SanctionApi {
  _SanctionApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<DedupeDetailsRespV1> sendSanctionCheck(
    SanctionCheckDetailsReq sanctionCheckDetailsReq, {
    bool? isNewOfferRequired,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'isNewOfferRequired': isNewOfferRequired
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(sanctionCheckDetailsReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DedupeDetailsRespV1>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v3/sanction',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DedupeDetailsRespV1.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DedupeDetailsRespV2> sendSanctionCheckV2(
      SanctionCheckDetailsReq sanctionCheckDetailsReq) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(sanctionCheckDetailsReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DedupeDetailsRespV2>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v3/sanction',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DedupeDetailsRespV2.fromJson(_result.data!);
    return value;
  }

  @override
  Future<dynamic> sendSanctionCheckDynamicV2(
      SanctionCheckDetailsReq sanctionCheckDetailsReq) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(sanctionCheckDetailsReq.toJson());
    final _result = await _dio.fetch(_setStreamType<dynamic>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          'fos/api/v3/sanction',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = _result.data;
    return value;
  }

  @override
  Future<VahanVerifyRes> vahanVerification(
      VahanVerifyReq vahanVerifyReq) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(vahanVerifyReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<VahanVerifyRes>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/asset/verify-asset',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = VahanVerifyRes.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VehicleDedupeApiResponse> vehicleDedupeCheckReq(
    Map<String, dynamic> vehicleDedupeCheckReq,
    String applicationId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(vehicleDedupeCheckReq);
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<VehicleDedupeApiResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/asset/vehicle-dedupe?applicationId=${applicationId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = VehicleDedupeApiResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ChangeRequestResp> changeRequest(
    String offerId,
    String applicationId,
    Map<String, dynamic> request,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request);
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<ChangeRequestResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/applications/${applicationId}/offers/${offerId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ChangeRequestResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DeviationsAndCondtionsResponse> submitDeviationsAndConditions(
    String offerId,
    String applicationId,
    DeviationsAndConditionsReq request,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DeviationsAndCondtionsResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v2/applications/${applicationId}/offers/${offerId}/deviation-conditions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DeviationsAndCondtionsResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<MlsResp> saveMlsFormData({
    required String offerId,
    required String applicationId,
    required MlsReq mlsReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(mlsReq.toJson());
    final _result =
        await _dio.fetch<Map<String, dynamic>>(_setStreamType<MlsResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/application/${applicationId}/offer/${offerId}/insurance',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = MlsResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<MlsGetResp> getMlsFormData({required String offerId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<MlsGetResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'offer/api/v1/offers/${offerId}/insurance',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = MlsGetResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<NoOfferResp> noOfferRequest({required NoOfferReq noOfferReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(noOfferReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<NoOfferResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/no-offer/proceed',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = NoOfferResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DedupeDetailsRespV1> selectOfferRequest({
    required String userId,
    required OfferSelectReq selectReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{r'userId': userId};
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(selectReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DedupeDetailsRespV1>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/offer/proceed',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DedupeDetailsRespV1.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SelectedMatchesResponse> updateSelectedMatchesForProbableMatches(
      {required SelectedMatchesRequest selectedMatchesRequest}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(selectedMatchesRequest.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<SelectedMatchesResponse>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/sanction/dedupe/proceed',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = SelectedMatchesResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GenerateRepaymentScheduleResp> generateRepaymentSchedule({
    required String offerId,
    required GenerateRepaymentScheduleReq generateRepaymentScheduleReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(generateRepaymentScheduleReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<GenerateRepaymentScheduleResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'offer/api/v1/offers/${offerId}/repayment-schedule/generate',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = GenerateRepaymentScheduleResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DedupeDetailsRespV1> getProbableMatches(
      {required String customerId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DedupeDetailsRespV1>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'customer/api/v1/customers/${customerId}/dedupe',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DedupeDetailsRespV1.fromJson(_result.data!);
    return value;
  }

  @override
  Future<OfferSelectSaveResp> saveSelectOfferId({required String id}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<OfferSelectSaveResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'offer/api/v1/offers/select?offerId=${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = OfferSelectSaveResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<UserApplicationDetailsResp> getUserApplicationDetails(
      {required String applicationId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<UserApplicationDetailsResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v1/applications/${applicationId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = UserApplicationDetailsResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ResetSanctionStatusRes> resetSanctionStatus(
      {required ResetSanctionStatusReq resetSanctionStatusReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(resetSanctionStatusReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ResetSanctionStatusRes>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/sanction/reset',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ResetSanctionStatusRes.fromJson(_result.data!);
    return value;
  }

  @override
  Future<UwApprovalRes> uwApproval({required String applicationId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<UwApprovalRes>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/application/${applicationId}/uw-approval',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = UwApprovalRes.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Qde23ProceedRes> qde2Proceed(
      {required Qde23ProceedReq qde23proceedReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(qde23proceedReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<Qde23ProceedRes>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/sanction/qde2/proceed',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = Qde23ProceedRes.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Qde23ProceedRes> qde3Proceed(
      {required Qde23ProceedReq qde23proceedReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(qde23proceedReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<Qde23ProceedRes>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/sanction/qde3/proceed',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = Qde23ProceedRes.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LoanUpdateRes> loanUpdate({
    required String applicationId,
    required LoanUpdateReq loanUpdateReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(loanUpdateReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<LoanUpdateRes>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v1/applications/${applicationId}/loan/update',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = LoanUpdateRes.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AssetUpdateRes> assetUpdate({
    required String applicationId,
    required AssetUpdateReq assetUpdateReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(assetUpdateReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<AssetUpdateRes>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v1/applications/${applicationId}/asset/update',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = AssetUpdateRes.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SanctionIsDefferalPresentResp> isDefferalPresent(
      {required String leadId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'leadId': leadId};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<SanctionIsDefferalPresentResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'backoffice/api/v1/isDeferralPresent',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = SanctionIsDefferalPresentResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CalculatePremiumResp> calculatePremium({
    required String offerId,
    required CalculatePremiumReq calculatePremiumReq,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(calculatePremiumReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<CalculatePremiumResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/offer/${offerId}/insurance/mibl-premium-calculation',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = CalculatePremiumResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VerifyVahanResp> verifyVahan(
      {required VerifyVahanReq verifyVahanReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(verifyVahanReq.toJson());
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<VerifyVahanResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v1/vehicle/fetch-details',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = VerifyVahanResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VerifyVahanRespZoop> verifyVahanZoop(
      {required VerifyVahanReqZoop verifyVahanReq}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(verifyVahanReq.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<VerifyVahanRespZoop>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v1/vehicle/fetch-details',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = VerifyVahanRespZoop.fromJson(_result.data!);
    return value;
  }

  @override
  Future<TotalExposureCadLimitResponse> cadlimitTotalExposure({
    required String userId,
    required String leadId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{r'userId': userId};
    _headers.removeWhere((k, v) => v == null);
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<TotalExposureCadLimitResponse>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'fos/api/v1/cad_limit/${leadId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = TotalExposureCadLimitResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DealerPayoutDetailsGetResp> fetchPayoutDetailsData(
      {required String applicationId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<DealerPayoutDetailsGetResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v2/applications/${applicationId}/payout',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = DealerPayoutDetailsGetResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SavePayoutiDetailsResp> savePayoutDetailsData(
      {required PayoutDetailsRequest request}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<SavePayoutiDetailsResp>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'loan/api/v2/applications/{applicationId}/payout',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = SavePayoutiDetailsResp.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BrokerPayoutDetailsGetResp> fetchBrokerPayoutDetailsData({
    required String brokerCode,
    required String verticalCode,
    required String contractType,
    required String sanctionedAmount,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<BrokerPayoutDetailsGetResp>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'master/api/v1/broker?brokerCode=${brokerCode}&verticalCode=${verticalCode}&contractType=${contractType}&amount=${sanctionedAmount}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = BrokerPayoutDetailsGetResp.fromJson(_result.data!);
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
