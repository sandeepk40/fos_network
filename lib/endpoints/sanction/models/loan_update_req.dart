import "package:json_annotation/json_annotation.dart";

part "loan_update_req.g.dart";

@JsonSerializable()
class LoanUpdateReq {
  @JsonKey(name: "requestedLoanAmount")
  final double requestedLoanAmount;

  @JsonKey(name: "loanTenure")
  final String? loanTenure;

  LoanUpdateReq({
    required this.requestedLoanAmount,
    this.loanTenure,
  });

  factory LoanUpdateReq.fromJson(Map<String, dynamic> json) =>
      _$LoanUpdateReqFromJson(json);

  Map<String, dynamic> toJson() => <String, dynamic>{
        "requestedLoanAmount": requestedLoanAmount,
        if (loanTenure != null) "loanTenure": loanTenure,
      };

  @override
  String toString() => toJson().toString();
}
