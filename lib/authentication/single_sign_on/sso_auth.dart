import "dart:async";

import "package:config/config.dart";
import "package:storage/storage.dart";
import "package:uuid/uuid.dart";

import "../../utils/code_challenge_provider.dart";

abstract class SSOAuth {
  Future<Uri> launchURL();

  String? getAuthCode({required String deepLink});
}

class SSOAuthImpl implements SSOAuth {
  late Config _config;
  late Uuid _uuid;
  late Storage _storage;

  SSOAuthImpl(Storage storage, Uuid uuid, Config config) {
    _uuid = uuid;
    _storage = storage;
    _config = config;
  }

  @override
  Future<Uri> launchURL() async {
    final String clientId = _config.getStringConfig(key: ConfigKeys.clientId);
    final String redirectUri =
        _config.getStringConfig(key: ConfigKeys.loginRedirectUri);
    final String state = _config.getStringConfig(key: ConfigKeys.loginState);
    final String nonce = _uuid.v4();
    final String url =
        _config.getStringConfig(key: ConfigKeys.apigeeUatHostName);
    final String endpoint =
        _config.getStringConfig(key: ConfigKeys.apigeeEndPoint);

    CodeChallengeProvider.destroyInstance();
    final codeChallengeProvider =
        await CodeChallengeProvider.getInstance(_storage);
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
        "code_challenge": await codeChallengeProvider.codeChallenge,
        "code_challenge_method": codeChallengeProvider.codeChallengeMethod,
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
