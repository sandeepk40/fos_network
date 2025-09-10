
import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/config_data_model.dart";

part "config_data_api.g.dart";

@RestApi()
abstract class ConfigDataApi {
  factory ConfigDataApi(Dio dio) = _ConfigDataApi;

  @GET("fos/api/v1/front-end/config")
  Future<ConfigDataModel> getConfigData({
    @Header("userId") required String userId
  });

}