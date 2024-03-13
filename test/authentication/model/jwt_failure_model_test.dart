import "package:flutter_test/flutter_test.dart";
import "package:network/authentication/model/jwt_failure_model.dart";

void main() {
  JWTFailureModel jwtFailureModel = JWTFailureModel();

  setUpAll(() {
    jwtFailureModel.email = "hello@world.com";
    jwtFailureModel.name = "Paul Atreides";
    jwtFailureModel.sub = "The mystery";
  });

  group("Test JWT Failure Model", () {
    test("is initialized", () {
      expect(jwtFailureModel.email, "hello@world.com");
      expect(jwtFailureModel.name, "Paul Atreides");
      expect(jwtFailureModel.sub, "The mystery");
    });
  });
}
