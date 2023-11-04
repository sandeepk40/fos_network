import "package:dio/dio.dart";

class MasterSyncFileDownloader {
  final Dio _dio;

  MasterSyncFileDownloader({required Dio dio}) : _dio = dio;

  void downloadFile(
      {required String path,
      required String downloadPath,
      required Function(int count, int total) onProgress}) {
    _dio.options.headers["Accept"] = "application/stream";
    _dio.download(path, downloadPath,
        onReceiveProgress: (int count, int total) {
      onProgress(count, total);
    });
  }
}
