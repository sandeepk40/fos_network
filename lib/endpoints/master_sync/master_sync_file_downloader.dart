import "package:dio/dio.dart";
import "package:flutter/widgets.dart";

import "../../authorization/authorization_interceptor.dart";
import "../../authorization/interceptor_without_auth.dart";
import "../../repository/models/result.dart";
import "models/master_sync_request_params.dart";

class MasterSyncFileDownloader {
  final Dio _dio;
  final Dio _dynamicMasterDio;

  MasterSyncFileDownloader({required Dio dio, required Dio dynamicMasterDio})
      : _dio = dio,
        _dynamicMasterDio = dynamicMasterDio;

  Future<Result<List<int>>> downloadFile(
      {required String path,
      required Function(int count, int total) onProgress}) async {
    _dio.options.headers["Accept"] = "application/stream";
    final Response response = await _dio
        .get(path, options: Options(responseType: ResponseType.bytes),
            onReceiveProgress: (int count, int total) {
      onProgress(count, total);
    });
    if (response.statusCode == 200) {
      return Result.success(response.data);
    }
    return Result.apiFailure(response.statusMessage);
  }

  Future<Result<List<int>>> downloadS3BucketFile(
      {required String path,
      required Function(int count, int total) onProgress}) async {
    _dio.interceptors
        .removeWhere((interceptor) => interceptor is AuthorizationInterceptor);
    _dio.interceptors.add(InterceptorWithoutAuth());

    _dio.options.baseUrl = "";
    final Response response = await _dio
        .get(path, options: Options(responseType: ResponseType.bytes),
            onReceiveProgress: (int count, int total) {
      onProgress(count, total);
    });
    if (response.statusCode == 200) {
      return Result.success(response.data);
    }
    return Result.apiFailure(response.statusMessage);
  }

  Future<Result<List<int>>> downloadDynamicMasterFile(
      {required String path,
      required MasterSyncRequestParams params,
      required Function(int count, int total) onProgress}) async {
    _dynamicMasterDio.options.headers["Accept"] = "application/stream";
    Map<String, dynamic> queryParams = params.toJson();
    queryParams.removeWhere((key, value) => value == null);

    final Response response = await _dynamicMasterDio.get(path,
    queryParameters: queryParams,
    options: Options(responseType: ResponseType.bytes));

    if (response.statusCode == 200) {
      return Result.success(response.data);
    }
    return Result.apiFailure(response.statusMessage);
  }
}
