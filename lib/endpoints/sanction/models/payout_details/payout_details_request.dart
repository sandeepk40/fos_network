
class PayoutDetailsRequest {
  DealerPayoutReqModel? dealerPayout;

  PayoutDetailsRequest({ this.dealerPayout});

  PayoutDetailsRequest.fromJson(Map<String, dynamic> json) {
    dealerPayout = json['dealerPayout'] != null
        ? new DealerPayoutReqModel.fromJson(json['dealerPayout'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.dealerPayout != null) {
      data['dealerPayout'] = this.dealerPayout!.toJson();
    }
    return data;
  }
}

class DealerPayoutReqModel {
  String? payoutSource;
  String? name;
  String? code;
  int? ploughBack;
  int? dealerLocationCode;
  List<SalesmanPayout>? salesmanPayout;

  DealerPayoutReqModel(
      {this.payoutSource,
        this.name,
        this.code,
        this.ploughBack,
        this.dealerLocationCode,
        this.salesmanPayout});

  DealerPayoutReqModel.fromJson(Map<String, dynamic> json) {
    payoutSource = json['payoutSource'];
    name = json['name'];
    code = json['code'];
    ploughBack = json['ploughBack'];
    dealerLocationCode = json['dealerLocationCode'];
    if (json['salesmanPayout'] != null) {
      salesmanPayout = <SalesmanPayout>[];
      json['salesmanPayout'].forEach((v) {
        salesmanPayout!.add(new SalesmanPayout.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['payoutSource'] = this.payoutSource;
    data['name'] = this.name;
    data['code'] = this.code;
    data['ploughBack'] = this.ploughBack;
    data['dealerLocationCode'] = this.dealerLocationCode;
    if (this.salesmanPayout != null) {
      data['salesmanPayout'] =
          this.salesmanPayout!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SalesmanPayout {
  String? code;
  int? payoutAmount;

  SalesmanPayout({this.code, this.payoutAmount});

  SalesmanPayout.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    payoutAmount = json['payoutAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['payoutAmount'] = this.payoutAmount;
    return data;
  }
}