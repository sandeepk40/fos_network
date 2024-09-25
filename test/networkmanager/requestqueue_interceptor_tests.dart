import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mockito/mockito.dart";
import "package:network/networkmanager/request_queue_interceptor.dart";

class MockRequestInterceptorHandler extends Mock
    implements RequestInterceptorHandler {}

class MockResponseInterceptorHandler extends Mock
    implements ResponseInterceptorHandler {}

class MockErrorInterceptorHandler extends Mock
    implements ErrorInterceptorHandler {}

void main() {
  late RequestQueueInterceptor interceptor;
  late MockRequestInterceptorHandler mockRequestHandler;
  late MockResponseInterceptorHandler mockResponseHandler;
  late MockErrorInterceptorHandler mockErrorHandler;
  setUp(() {
    interceptor = RequestQueueInterceptor();
    mockRequestHandler = MockRequestInterceptorHandler();
    mockResponseHandler = MockResponseInterceptorHandler();
    mockErrorHandler = MockErrorInterceptorHandler();
  });
  group("SilentRequestCancellationInterceptor", () {
    test("allows first request to proceed", () {
      final options = RequestOptions(path: "/test");
      interceptor.onRequest(options, mockRequestHandler);
      verify(mockRequestHandler.next(options)).called(1);
    });

    test("silently cancels duplicate request", () {
      final options1 = RequestOptions(path: "/test");
      final options2 = RequestOptions(path: "/test");

      interceptor.onRequest(options1, mockRequestHandler);
      interceptor.onRequest(options2, mockRequestHandler);

      verify(mockRequestHandler.next(options1)).called(1);
      verifyNever(mockRequestHandler.next(options2));
    });

    test("allows different requests to proceed", () {
      final options1 = RequestOptions(path: "/test1");
      final options2 = RequestOptions(path: "/test2");

      interceptor.onRequest(options1, mockRequestHandler);
      interceptor.onRequest(options2, mockRequestHandler);

      verify(mockRequestHandler.next(options1)).called(1);
      verify(mockRequestHandler.next(options2)).called(1);
    });

    test("removes request from active list on response", () {
      final options = RequestOptions(path: "/test");
      final response = Response(requestOptions: options, statusCode: 200);

      interceptor.onRequest(options, mockRequestHandler);
      interceptor.onResponse(response, mockResponseHandler);

      // Should allow a new request with the same path
      interceptor.onRequest(options, mockRequestHandler);
      verify(mockRequestHandler.next(options)).called(2);
    });

    test("removes request from active list on error", () {
      final options = RequestOptions(path: "/test");
      final error = DioException(requestOptions: options, error: "Test error");

      interceptor.onRequest(options, mockRequestHandler);
      interceptor.onError(error, mockErrorHandler);

      // Should allow a new request with the same path
      interceptor.onRequest(options, mockRequestHandler);
      verify(mockRequestHandler.next(options)).called(2);
    });

    test("cancelAllRequests cancels all active requests", () {
      final options1 = RequestOptions(path: "/test1");
      final options2 = RequestOptions(path: "/test2");

      interceptor.onRequest(options1, mockRequestHandler);
      interceptor.onRequest(options2, mockRequestHandler);

      interceptor.cancelAllRequests();

      // Should allow new requests after cancellation
      interceptor.onRequest(options1, mockRequestHandler);
      interceptor.onRequest(options2, mockRequestHandler);

      verify(mockRequestHandler.next(options1)).called(2);
      verify(mockRequestHandler.next(options2)).called(2);
    });
  });
}
