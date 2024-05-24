import "package:config/config.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mockito/annotations.dart";
import "package:mockito/mockito.dart";
import "package:network/assets/constants.dart";
import "package:network/authentication/single_sign_on/sso_auth.dart";
import "package:storage/storage_manager.dart";
import "package:uuid/uuid.dart";

import "../../authorization/authorization_interceptor_test.mocks.dart";
import "../apigee/apigee_auth_storage_test.mocks.dart";
import "sso_auth_test.mocks.dart";

@GenerateMocks([Config])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SSOAuthImpl ssoAuth;
  late Storage mockStorage;
  late MockConfig mockConfig;
  late Uuid mockUuid;

  setUpAll(() {
    mockStorage = MockStorage();
    mockConfig = MockConfig();
    mockUuid = MockUuid();
    when(mockConfig.getStringConfig(key: ConfigKeys.clientId))
        .thenReturn("clientId");
    when(mockConfig.getStringConfig(key: ConfigKeys.loginRedirectUri))
        .thenReturn("loginRedirectUri");
    when(mockConfig.getStringConfig(key: ConfigKeys.loginState))
        .thenReturn("loginState");
    when(mockConfig.getStringConfig(key: ConfigKeys.apigeeUatHostName))
        .thenReturn("api-uat.mmfsl.com");
    when(mockConfig.getStringConfig(key: ConfigKeys.apigeeEndPoint))
        .thenReturn("/oauth/oidc/v1/authorize");
    when(mockUuid.v4())
        .thenAnswer((realInvocation) => "someveryrandomeandlonguuid");
    when(mockStorage.setItem(key: codeChallengeKey, value: "sha256Value"))
        .thenAnswer((value) async {
      return;
    });
    when(mockStorage.setItem(
            key: codeVerifierKey, value: "randomGeneratedString"))
        .thenAnswer((value) async {
      return;
    });
    when(mockStorage.getItem(key: codeVerifierKey))
        .thenAnswer((value) async => "randomGeneratedString");
    when(mockStorage.getItem(key: codeChallengeKey))
        .thenAnswer((value) async => "sha256Value");

    ssoAuth = SSOAuthImpl(mockStorage, mockUuid, mockConfig);
  });

  test("should generate correct launch url", () async {
    final uri = await ssoAuth.launchURL();
    final url = uri.toString();
    final expectedURL =
        "https://api-uat.mmfsl.com/oauth/oidc/v1/authorize?client_id=clientId&redirect_uri=loginRedirectUri&"
        "response_type=code&state=loginState&scope=openid%2Bprofile%2Boffline_access&nonce=someveryrandomeandlonguuid&"
        "code_challenge=sha256Value&code_challenge_method=S256";
    expect(url, expectedURL);
  });

  test("should extract auth code form deeplink", () async {
    final dummyDeepLink =
        "myApp://some-callback?code=my_code&scope=openid%20email%20profile&state=state";
    final actualResult = ssoAuth.getAuthCode(deepLink: dummyDeepLink);
    expect(actualResult, "my_code");
  });
}
