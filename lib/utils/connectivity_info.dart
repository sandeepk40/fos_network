import "dart:async";
import "dart:io";

import "package:connectivity_plus/connectivity_plus.dart";
import "package:flutter/foundation.dart";
import "package:http/http.dart" as http;

abstract class InternetAddressInfo {
  Future<bool> checkInternet();
}

class NetworkConnectivityInfo {
  final Connectivity _connectivity;
  final InternetAddressInfo _internetAddressInfo;

  NetworkConnectivityInfo()
      : _connectivity = Connectivity(),
        _internetAddressInfo = InternetAddressInfoImpl();

  Future<bool> isConnected() async {
    final connectivityResult = await _connectivity.checkConnectivity();

    if (connectivityResult.first == ConnectivityResult.mobile ||
        connectivityResult.first == ConnectivityResult.wifi) {
      return true;
    }

    return false;
  }

  Future<bool> isInternetAvailable() async {
    return await isConnected() && await _internetAddressInfo.checkInternet();
  }
}

class InternetAddressInfoImpl implements InternetAddressInfo {
  @override
  Future<bool> checkInternet() async {
    try {
      return await hasInternetAccess;
    } catch (e) {
      return Future.value(false);
    }
  }

  final List<InternetCheckOption> _internetCheckOptions = [
    InternetCheckOption(uri: Uri.parse("https://www.google.com/")),
  ];

  Future<bool> get hasInternetAccess async {
    final completer = Completer<bool>();
    int length = _internetCheckOptions.length;

    for (final option in _internetCheckOptions) {
      unawaited(
        _checkReachabilityFor(option).then((result) {
          length -= 1;

          if (completer.isCompleted) return;

          if (result.isSuccess) {
            completer.complete(true);
          } else if (length == 0) {
            completer.complete(false);
          }
        }),
      );
    }

    return completer.future;
  }

  Future<InternetCheckResult> _checkReachabilityFor(
    InternetCheckOption option,
  ) async {
    try {
      final response = await compute((_) {
        HttpOverrides.global = InternetCheckerHttpOverrides();
        return http
            .head(option.uri, headers: option.headers)
            .timeout(option.timeout);
      }, null);

      return InternetCheckResult(
        option: option,
        isSuccess: option.responseStatusFn(response),
      );
    } catch (e) {
      return InternetCheckResult(
        option: option,
        isSuccess: false,
      );
    }
  }
}

class InternetCheckerHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          ((X509Certificate cert, String host, int port) {
        if (host == "www.google.com") {
          return true;
        }
        return false;
      });
  }
}

typedef ResponseStatusFn = bool Function(http.Response response);

class InternetCheckOption {
  InternetCheckOption({
    required this.uri,
    this.timeout = const Duration(seconds: 3),
    this.headers = const {},
    ResponseStatusFn? responseStatusFn,
  }) : responseStatusFn = responseStatusFn ?? defaultResponseStatusFn;

  static ResponseStatusFn defaultResponseStatusFn = (response) {
    return response.statusCode == 200;
  };
  final Uri uri;
  final Duration timeout;
  final Map<String, String> headers;
  final ResponseStatusFn responseStatusFn;
  @override
  String toString() {
    return "InternetCheckOption(\n"
        "  uri: $uri,\n"
        "  timeout: $timeout,\n"
        "  headers: ${headers.toString()}\n"
        ")";
  }
}

class InternetCheckResult {
  InternetCheckResult({
    required this.option,
    required this.isSuccess,
  });
  final InternetCheckOption option;
  final bool isSuccess;

  @override
  String toString() {
    return "InternetCheckResult(\n"
        '  option: ${option.toString().replaceAll('\n', '\n  ')},\n'
        "  isSuccess: $isSuccess\n"
        ")";
  }
}
