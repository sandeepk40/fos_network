import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "models/post_lat_long_request.dart";
import "models/post_lat_long_response.dart";

part "post_lat_long_info_api.g.dart";

@RestApi()
abstract class LocationApi {
  factory LocationApi(Dio dio) = _LocationApi;

  @POST("conveyance/pushvisitData")
  Future<PostLatLongResponse> postUserLocation(
      {@Body() required PostLatLongRequest locationReq});
}
