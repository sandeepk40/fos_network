import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "models/master_data_resp.dart";
import "models/master_data_tables_detail_resp.dart";

part "master_sync_api.g.dart";

@RestApi()
abstract class MasterSyncApi {
  factory MasterSyncApi(Dio dio) = _MasterSyncApi;

  @GET("api/v1/dealers/{nextPage}")
  Future<DealerMasterModel> fetchAllDealers(@Path("nextPage") String nextPage);

  @GET("master/api/v2/getAll/master-metadata")
  Future<MasterDataTablesDetailResp> getMasterDataTablesDetail(
      {@Header("userId") required String userId});

  @GET("api/v1/assets/{nextPage}")
  Future<AssetMasterModel> fetchAllAssets(@Path("nextPage") String nextPage);
}
