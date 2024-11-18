import "package:dio/dio.dart";
import "package:retrofit/error_logger.dart";
import "package:retrofit/http.dart";

import "models/asset_inspection_req.dart";
import "models/asset_inspection_resp.dart";
import "models/asset_inspection_update_resp.dart";

part "asset_inspection_api.g.dart";

@RestApi()
abstract class AssetInspectionAPI {
  factory AssetInspectionAPI(Dio dio) = _AssetInspectionAPI;

  @GET("loan/api/v1/applications/asset-inspection/{applicationId}")
  Future<AssetInspectionResp> fetchAssetInspectionDetails(
      {@Path("applicationId") required String applicationId});

  @POST("loan/api/v1/applications/{applicationId}/update-asset")
  Future<AssetInspectionUpdateResp> updateAssetInspectionDetails(
      {@Path("applicationId") required String applicationId,
      @Body() required AssetInspectionReq assetInspectionRequest});
}
