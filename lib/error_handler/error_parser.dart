import "../endpoints/common/error_response.dart";

class ErrorParser {
  static String parse(ErrorResponse errorResponse) {
    return errorResponse.messages.join(" or/and ");
  }
}
