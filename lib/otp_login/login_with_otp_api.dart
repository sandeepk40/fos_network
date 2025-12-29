import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/generate_otp_request_params.dart";
import "models/generate_otp_response.dart";
import "models/verify_otp_response.dart";

part "login_with_otp_api.g.dart";

@RestApi()
abstract class LoginWithOtpApi {
  factory LoginWithOtpApi(Dio dio) = _LoginWithOtpApi;

  @POST("fos/api/v1/otp/generateotp")
  Future<GenerateOtpResponse> generateOtp(
      {@Body() required GenerateOtpRequestParams params});

  @POST("fos/api/v1/otp/regenerateotp")
  Future<GenerateOtpResponse> reGenerateOtp(
      {@Body() required GenerateOtpRequestParams params});

  @POST("fos/api/v1/otp/verifyotp")
  Future<VerifyOtpResponse> verifyOtp(
      {@Body() required Map<String, dynamic> data});
}
