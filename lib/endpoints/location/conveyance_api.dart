import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/location_req.dart";
import "models/location_resp.dart";

part "conveyance_api.g.dart";

@RestApi()
abstract class LocationApi {
  factory LocationApi (Dio dio) = _LocationApi ;

  @POST("conveyance/record-conveyance")
  Future<LocationResp> postUserLocation(
      {@Header("userId") required String userId,
        @Body() required LocationReq locationReq});
}
