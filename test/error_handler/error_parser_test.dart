import "package:flutter_test/flutter_test.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/error_handler/error_parser.dart";

void main() {
  setUpAll(() {});

  group("Error parser ", () {
    ErrorResponse errorResponse = ErrorResponse("E10003", [
      "First Name should have alphabets",
      "Middle Name should have alphabets",
      "Last Name should have alphabets",
      "Phone number must have exactly 10 digits",
      "Please provide valid email address"
    ]);
    test("should combine error messages from array into a single string",
        () async {
      final expectedErrorMsg =
          "First Name should have alphabets or/and Middle Name should have alphabets or/and Last Name should have alphabets or/and Phone number must have exactly 10 digits or/and Please provide valid email address";
      final parsedErrorMsg = ErrorParser.parse(errorResponse);
      expect(parsedErrorMsg, expectedErrorMsg);
    });
  });
}
