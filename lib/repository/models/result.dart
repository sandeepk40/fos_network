import "../../endpoints/common/error_response.dart";
import "../../error_handler/error_interceptor.dart";
import "../../error_handler/error_parser.dart";

enum Status { Success, Failure }

abstract class Result<T> {
  final Status status;

  const Result._(this.status);

  const factory Result.success(T data) = Success<T>;

  factory Result.failure(ErrorResponse? errorResponse) = Fail<T>;

  factory Result.apiFailure(Object? e) = Fail<T>.apiFailure;
}

class Fail<T> extends Result<T> {
  late String? errorMessage;
  String? errorCode;
  late int? getHttpStatusCode = ErrorInterceptor.getStatusCode;
  Fail(ErrorResponse? errorResponse) : super._(Status.Failure) {
    if (errorResponse != null) {
      this.errorMessage = ErrorParser.parse(errorResponse);
      this.errorCode = errorResponse.code;
    } else {
      this.errorMessage = "Technical error occurred";
    }
  }

  Fail.apiFailure(Object? e) : super._(Status.Failure) {
    this.errorMessage = e != null ? e.toString() : "API Failure";
    this.errorCode =
        getHttpStatusCode == null ? null : getHttpStatusCode.toString();
  }
}

class Success<T> extends Result<T> {
  final T data;

  const Success(this.data) : super._(Status.Success);
}

enum APIStatus { success, failure }

APIStatus checkResponseStatus(String? status) {
  if (status == "success" || status == "SUCCESS") {
    return APIStatus.success;
  }
  return APIStatus.failure;
}
