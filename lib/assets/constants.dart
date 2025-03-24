const String APIGEE_HOST_NAME = "APIGEE_HOST_NAME";
// const String CLIENT_ID = "CLIENT_ID";
// const String CLIENT_SECRET = "CLIENT_SECRET";
const String LOGIN_REDIRECT_URI = "LOGIN_REDIRECT_URI";
const String LOGIN_STATE = "LOGIN_STATE";
const String APIGEE_UAT_HOST_NAME = "APIGEE_UAT_HOST_NAME";
const String APIGEE_END_POINT = "APIGEE_END_POINT";
const String TOKEN_PATH = "/oauth/oidc/v1/";
const String generateUrl = "token";
const String revokeUrl = "revokeToken";
const String validateUrl = "validate";
const String regenerateUrl = "refreshAccessToken";
const String accessTokenKey = "ACCESS_TOKEN";
const String refreshTokenKey = "REFRESH_TOKEN";
const String accessTokenExpiryInMsKey = "ACCESS_TOKEN_EXPIRY";
const String refreshTokenExpiryInMsKey = "REFRESH_TOKEN_EXPIRY";
const String unencryptedPayload = "unencryptedPayload";
const String X_ENCRYPTION_KEY = "x-encryption-key";
const String AES_KEY = "aes-key";
const String CORRELATION_ID = "correlation-id";
const String IS_ENCRYPTION_ENABLED = "IS_ENCRYPTION_ENABLED";
const String IS_AUTH_ENABLED = "IS_AUTH_ENABLED";
const String MPIN_KEY = "MPIN_KEY";
const String USER_VERTICAL_CODE = "USER_VERTICAL_CODE";
const String MPIN_EXPIRY_KEY = "MPIN_EXPIRY_KEY";
const String MPIN_ATTEMPT_KEY = "MPIN_ATTEMPT_KEY";
const String VEHICLE_DEDUPE_STATE = "VEHICLE_DEDUPE_STATE";
const String vehicleDedupeCompleted = "DEDUPE_COMPLETED";
const String vehicleDedupeNotCompleted = "DEDUPE_NOT_COMPLETED";

const String userID = "USER_ID";
const String userLoggedIn = "USER_LOGGED_IN"; //
const String pushTokenKey = "PUSH_TOKEN";
const String apigeeDevHostPath = "oauth/cc/v1/token-dynamic-user?sapid=";
const String codeVerifierKey = "codeVerifier";
const String codeChallengeKey = "codeChallenge";

enum TokenMethod { generate, revoke, validate, regenerate }
