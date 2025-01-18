import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";

import "../error_handler/interceptor_error_response.dart";
import "../utils/connectivity_info.dart";

class NetworkInterceptor extends Interceptor {
  final NetworkConnectivityInfo _networkConnectivityInfo;

  NetworkInterceptor() : _networkConnectivityInfo = NetworkConnectivityInfo();

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    bool isNetworkAvailable = await _networkConnectivityInfo.isInternetAvailable();
    if (isNetworkAvailable) {
      handler.next(options);
    } else {
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kNetworkConnectivityError,
      ));
    }
  }
}
