import "dart:async";
import "dart:io";

import "package:connectivity_plus/connectivity_plus.dart";
import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";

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
  static const _hostName = "https://www.google.com";

  @override
  Future<bool> checkInternet() async {
    try {
      final result = await InternetConnectionCheckerPlus.createInstance(
        addresses: [AddressCheckOptions(Uri.parse(_hostName))],
      ).hasConnection;
      return Future.value(result);
    } catch (e) {
      return Future.value(false);
    }
  }
}
