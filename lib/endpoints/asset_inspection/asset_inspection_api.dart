import "package:dio/dio.dart";
import "package:retrofit/error_logger.dart";
import "package:retrofit/http.dart";

import "models/asset_inspection_resp.dart";

part "asset_inspection_api.g.dart";

@RestApi()
abstract class AssetInspectionAPI {
  factory AssetInspectionAPI(Dio dio) = _AssetInspectionAPI;

  @POST("asset-inspection/{applicationId}")
  Future<AssetInspectionResp> fetchAssetInspectionDetails(
      {@Path("applicationId") required String applicationId});
}
