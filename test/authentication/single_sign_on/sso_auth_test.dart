import "dart:io";

import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:flutter_test/flutter_test.dart";
import "package:network/authentication/single_sign_on/sso_auth.dart";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SSOAuthImpl ssoAuth;

  setUpAll(() {
    ssoAuth = SSOAuthImpl();
    dotenv.testLoad(
        fileInput: File("test/authentication/single_sign_on/test.env")
            .readAsStringSync());
  });

  test("should generate correct launch url", () async {
    final uri = await ssoAuth.launchURL();
    final url = uri.toString();
    int len = url.length;
    final urlWithoutNonce = url.substring(0, len - 36);
    final expectedURL =
        "https://www.example.com/path/sub_path/v1/authorize?client_id=SOME_CLIENT_ID&redirect_uri=myApp%3A%2F%2Fsuccess-callback&response_type=code&state=login_state&scope=openid%2Bprofile%2Boffline_access&nonce=";
    expect(urlWithoutNonce, expectedURL);
  });

  test("should extract auth code form deeplink", () async {
    final dummyDeepLink =
        "myApp://some-callback?code=my_code&scope=openid%20email%20profile&state=state";
    final actualResult = ssoAuth.getAuthCode(deepLink: dummyDeepLink);
    expect(actualResult, "my_code");
  });
}
