import "dart:async";

import "package:config/config.dart";
import "package:uuid/uuid.dart";

abstract class SSOAuth {
  Future<Uri> launchURL();

  String? getAuthCode({required String deepLink});
}

class SSOAuthImpl implements SSOAuth {
  late Config _config;

  SSOAuthImpl() {
    _config = Config.manager;
  }

  @override
  Future<Uri> launchURL() async {
    var uuid = Uuid();
    final clientId = _config.get(ConfigKeys.clientId);
    final redirectUri = _config.get(ConfigKeys.loginRedirectUri);
    final state = _config.get(ConfigKeys.loginState);
    final nonce = uuid.v4();
    final url = _config.get(ConfigKeys.apigeeUatHostName);
    final endpoint = _config.get(ConfigKeys.apigeeEndPoint);

    final ssoUrl = Uri.https(
      url,
      endpoint,
      {
        "client_id": clientId,
        "redirect_uri": redirectUri,
        "response_type": "code",
        "state": state,
        "scope": "openid+profile+offline_access",
        "nonce": nonce,
      },
    );

    return ssoUrl;
  }

  @override
  String? getAuthCode({required String deepLink}) {
    final Uri uri = Uri.parse(deepLink);
    final String? code = uri.queryParameters["code"];

    return code;
  }
}
