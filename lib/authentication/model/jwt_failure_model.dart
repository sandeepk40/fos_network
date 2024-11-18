import "user_info_model.dart";

class JWTFailureModel implements UserInfoModel {
  @override
  String? email;

  @override
  String? name;

  @override
  String? sub;

  @override
  String? mobileNo;

  @override
  Map<String, dynamic> toJson() {
    return {};
  }
}
