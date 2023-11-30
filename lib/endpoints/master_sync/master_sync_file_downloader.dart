import "package:dio/dio.dart";

import "../../repository/models/result.dart";

class MasterSyncFileDownloader {
  final Dio _dio;

  MasterSyncFileDownloader({required Dio dio}) : _dio = dio;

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
}
