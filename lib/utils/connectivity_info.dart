import "dart:io";

import "package:connectivity_plus/connectivity_plus.dart";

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

    if (connectivityResult == ConnectivityResult.mobile ||
        connectivityResult == ConnectivityResult.wifi) {
      return true;
    }

    return false;
  }

  Future<bool> isInternetAvailable() async {
    return await isConnected() && await _internetAddressInfo.checkInternet();
  }
}

class InternetAddressInfoImpl implements InternetAddressInfo {
  static const _hostName = "google.com";

  @override
  Future<bool> checkInternet() async {
    try {
      final result =
          await InternetAddress.lookup(_hostName).timeout(Duration(seconds: 4));

      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return Future.value(true);
      } else {
        return Future.value(false);
      }
    } catch (e) {
      return Future.value(false);
    }
  }
}
