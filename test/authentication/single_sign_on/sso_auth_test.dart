import "dart:io";

import "package:flutter_test/flutter_test.dart";
import "package:network/authentication/single_sign_on/sso_auth.dart";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SSOAuthImpl ssoAuth;

  setUpAll(() {
    ssoAuth = SSOAuthImpl();
  });

  test("should generate correct launch url", () async {
    final uri = await ssoAuth.launchURL();
    final url = uri.toString();
    int len = url.length;
    final urlWithoutNonce = url.substring(0, len - 36);
    final expectedURL =
        "https://api-uat.mmfsl.com/oauth/oidc/v1/authorize?client_id=sample_client_id&redirect_uri=mffos%3D%2F%2Flogin-callback&response_type=code&state=430qmnt&scope=openid%2Bprofile%2Boffline_access&nonce=";
    expect(urlWithoutNonce, expectedURL);
  });

  test("should extract auth code form deeplink", () async {
    final dummyDeepLink =
        "myApp://some-callback?code=my_code&scope=openid%20email%20profile&state=state";
    final actualResult = ssoAuth.getAuthCode(deepLink: dummyDeepLink);
    expect(actualResult, "my_code");
  });
}
