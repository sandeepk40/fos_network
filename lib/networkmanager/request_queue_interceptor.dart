import "package:dio/dio.dart";
import "package:flutter/widgets.dart";

class RequestQueueInterceptor extends Interceptor {
  final Map<String, CancelToken> _activeRequests = {};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestKey = _getRequestKey(options);

    ///By passing the check due to cancelling API's issues
    if (_activeRequests.containsKey(requestKey) &&
        !(requestKey.contains("/upload")) &&
        !(requestKey.contains("sdui")) &&
        !(requestKey.contains("dde")) &&
        !(requestKey.contains("sanction")) &&
        !(requestKey.contains("banking")) &&
        !(requestKey.contains("document")) &&
        !(requestKey.contains("customers")) &&
        !(requestKey.contains("offer")) &&
        !(requestKey.contains("payout")) &&
        !(requestKey.contains("download")) &&
        !(requestKey.contains("accordions")) &&
        !(requestKey.contains("sme-dms-upload")) &&
        !requestKey.contains("getDocumentJSON")) {
      // There's an active request, so silently cancel this new one
      debugPrint("Silently cancelling duplicate request: $requestKey");
      // Instead of rejecting, we simply don't call handler.next()
      // This effectively "swallows" the request without throwing an error
      // prduction bug fixed as duplicate request handled.
      return;
    }

    // No active request, so let this one proceed
    final cancelToken = CancelToken();
    _activeRequests[requestKey] = cancelToken;
    options.cancelToken = cancelToken;
    debugPrint("Request started: $requestKey");
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _completeRequest(response.requestOptions);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _completeRequest(err.requestOptions);
    handler.next(err);
  }

  void _completeRequest(RequestOptions options) {
    final requestKey = _getRequestKey(options);
    debugPrint("Request completed: $requestKey");
    _activeRequests.remove(requestKey);
  }

  String _getRequestKey(RequestOptions options) {
    // unique key for each type of request
    return "${options.method}:${options.path}";
  }

  void cancelAllRequests() {
    for (var cancelToken in _activeRequests.values) {
      cancelToken.cancel("Cancelled by user");
    }
    _activeRequests.clear();
  }
}
