import "package:storage/storage.dart";

import "../../assets/constants.dart";
import "apigee_auth_model.dart";

abstract class ApigeeAuthStorage {
  Future<void> saveTokens({required ApigeeAuthModel apigeeAuthModel});

  Future<ApigeeAuthModel> getTokens();

  Future<void> clearTokens();
}

class ApigeeAuthStorageImpl implements ApigeeAuthStorage {
  final Storage _secureStorage;

  ApigeeAuthStorageImpl(Storage secureStorage) : _secureStorage = secureStorage;

  @override
  Future<void> saveTokens({required ApigeeAuthModel apigeeAuthModel}) async {
    await _secureStorage.setItem(
        key: accessTokenKey, value: apigeeAuthModel.accessToken);
    await _secureStorage.setItem(
        key: accessTokenExpiryInMsKey,
        value: apigeeAuthModel.accessTokenExpiryInMsSinceEpoch);

    await _secureStorage.setItem(
        key: refreshTokenKey, value: apigeeAuthModel.refreshToken);
    await _secureStorage.setItem(
        key: refreshTokenExpiryInMsKey,
        value: apigeeAuthModel.refreshTokenExpiryInMsSinceEpoch);
  }

  @override
  Future<ApigeeAuthModel> getTokens() async {
    final accessToken = await _secureStorage.getItem(key: accessTokenKey);
    final accessTokenExpiryInMs =
        await _secureStorage.getItem(key: accessTokenExpiryInMsKey);

    final refreshToken = await _secureStorage.getItem(key: refreshTokenKey);
    final refreshTokenExpiryInMs =
        await _secureStorage.getItem(key: refreshTokenExpiryInMsKey);

    /// when secure storage doesn't have token
    if ((accessToken == null || refreshToken == null) ||
        (accessTokenExpiryInMs == null || refreshTokenExpiryInMs == null)) {
      return ApigeeAuthModel.noTokenInSecureStorage();
    }

    return ApigeeAuthModel.fromSecureStorage(
        accessToken: accessToken,
        accessTokenExpiryInMs: accessTokenExpiryInMs,
        refreshToken: refreshToken,
        refreshTokenExpiryInMs: refreshTokenExpiryInMs);
  }

  @override
  Future<void> clearTokens() async {
    _secureStorage.deleteItem(key: accessTokenKey);
    _secureStorage.deleteItem(key: accessTokenExpiryInMsKey);
    _secureStorage.deleteItem(key: refreshTokenKey);
    _secureStorage.deleteItem(key: refreshTokenExpiryInMsKey);
  }
}
