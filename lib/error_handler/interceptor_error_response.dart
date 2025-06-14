class ErrorInterceptorConstants {
  static const kInterceptorError = {
    "status": "interceptor error",
    "errorResponse": {
      "code": "0000",
      "messages": ["No response received from Server"]
    }
  };

  static Map<String, dynamic> kApigeeError = {
    "status": "gateway error",
    "errorResponse": {
      "code": "0000",
      "messages": [
        "We are experiencing a temporary issue with the server. Please check back shortly or reach out to support if the problem continues."
      ]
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
