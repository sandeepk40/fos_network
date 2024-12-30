class ErrorInterceptorConstants {
  static const kInterceptorError = {
    "status": "interceptor error",
    "errorResponse": {
      "code": "0000",
      "messages": ["No response received from Server"]
    }
  };

  static const kNetworkConnectivityError = {
    "status": "network error",
    "errorResponse": {
      "code": "",
      "messages": [
        "No Network found\n Please connect to mobile data or WIFI to continue using the app"
      ]
    }
  };
}
