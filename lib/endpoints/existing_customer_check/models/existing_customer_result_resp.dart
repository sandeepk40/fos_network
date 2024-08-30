import 'package:json_annotation/json_annotation.dart';

part 'existing_customer_result_resp.g.dart';

@JsonSerializable()
class ExistingCustomerResultResp {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "data")
  final ResultCardData? data;

  ExistingCustomerResultResp ({
    this.status,
    this.data,
  });

  factory ExistingCustomerResultResp.fromJson(Map<String, dynamic> json) {
    return _$ExistingCustomerResultRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ExistingCustomerResultRespToJson(this);
  }
}

@JsonSerializable()
class ResultCardData {
  @JsonKey(name: "customerDetails")
  final List<CustomerDetails>? customerDetails;
  @JsonKey(name: "customerType")
  final List<String>? customerType;

  ResultCardData ({
    this.customerDetails,
    this.customerType,
  });

  factory ResultCardData.fromJson(Map<String, dynamic> json) {
    return _$ResultCardDataFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ResultCardDataToJson(this);
  }
}

@JsonSerializable()
class CustomerDetails {
  @JsonKey(name: "hpaNo")
  final String? hpaNo;
  @JsonKey(name: "npaInd")
  final String? npaInd;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "bill1")
  final String? bill1;
  @JsonKey(name: "refinance")
  final String? refinance;
  @JsonKey(name: "age")
  final String? age;
  @JsonKey(name: "emailId")
  final dynamic? emailId;
  @JsonKey(name: "maxAgePrvmon")
  final String? maxAgePrvmon;
  @JsonKey(name: "odAmount")
  final String? odAmount;
  @JsonKey(name: "branchName")
  final String? branchName;
  @JsonKey(name: "soh")
  final String? soh;
  @JsonKey(name: "sohDt")
  final String? sohDt;
  @JsonKey(name: "lstRcptdt")
  final String? lstRcptdt;
  @JsonKey(name: "tenure")
  final String? tenure;
  @JsonKey(name: "regno")
  final String? regno;
  @JsonKey(name: "engno")
  final String? engno;
  @JsonKey(name: "chsno")
  final String? chsno;
  @JsonKey(name: "accIrr")
  final String? accIrr;
  @JsonKey(name: "lstRcptno")
  final String? lstRcptno;
  @JsonKey(name: "rcptType")
  final String? rcptType;
  @JsonKey(name: "prdcty")
  final String? prdcty;
  @JsonKey(name: "afcReceivable")
  final String? afcReceivable;
  @JsonKey(name: "afcReceived")
  final String? afcReceived;
  @JsonKey(name: "futcnt")
  final String? futcnt;
  @JsonKey(name: "acctYyyymm")
  final String? acctYyyymm;
  @JsonKey(name: "misSector")
  final String? misSector;
  @JsonKey(name: "busVertical")
  final String? busVertical;
  @JsonKey(name: "busVerticalName")
  final String? busVerticalName;
  @JsonKey(name: "collVertical")
  final String? collVertical;
  @JsonKey(name: "assetCd")
  final String? assetCd;
  @JsonKey(name: "lstdate")
  final String? lstdate;
  @JsonKey(name: "instCd")
  final String? instCd;
  @JsonKey(name: "clusterId")
  final String? clusterId;
  @JsonKey(name: "mktgExec")
  final String? mktgExec;
  @JsonKey(name: "sector")
  final dynamic? sector;
  @JsonKey(name: "lossBooked")
  final dynamic? lossBooked;
  @JsonKey(name: "hpaDate")
  final String? hpaDate;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "latestRepoReleaseDt")
  final dynamic? latestRepoReleaseDt;
  @JsonKey(name: "latestBadDeptDt")
  final dynamic? latestBadDeptDt;
  @JsonKey(name: "repo")
  final String? repo;
  @JsonKey(name: "repoRelese")
  final String? repoRelese;
  @JsonKey(name: "numberOfInstalmentPending")
  final String? numberOfInstalmentPending;
  @JsonKey(name: "mobileNo")
  final String? mobileNo;
  @JsonKey(name: "roleInExistingContract")
  final String? roleInExistingContract;
  @JsonKey(name: "subStatusDesc")
  final String? subStatusDesc;
  @JsonKey(name: "entityType")
  final String? entityType;
  @JsonKey(name: "contractStatus")
  final String? contractStatus;
  @JsonKey(name: "parentLoanRepaymentAccount")
  final String? parentLoanRepaymentAccount;
  @JsonKey(name: "kycApplicable")
  final dynamic? kycApplicable;
  @JsonKey(name: "gender")
  final String? gender;
  @JsonKey(name: "dateOfBirth")
  final String? dateOfBirth;
  @JsonKey(name: "maritalStatus")
  final String? maritalStatus;
  @JsonKey(name: "constitution")
  final String? constitution;
  @JsonKey(name: "preferedLanguage")
  final String? preferedLanguage;
  @JsonKey(name: "customerSegment")
  final String? customerSegment;
  @JsonKey(name: "customerIndustry")
  final String? customerIndustry;
  @JsonKey(name: "numOfChildrenOrPartners")
  final String? numOfChildrenOrPartners;
  @JsonKey(name: "educationalQualification")
  final String? educationalQualification;
  @JsonKey(name: "noOfDependents")
  final String? noOfDependents;
  @JsonKey(name: "noOfEarningMembers")
  final String? noOfEarningMembers;
  @JsonKey(name: "customerCode")
  final String? customerCode;
  @JsonKey(name: "incomeSource")
  final String? incomeSource;
  @JsonKey(name: "totalLoanAccountLinked")
  final String? totalLoanAccountLinked;
  @JsonKey(name: "linkedLoan")
  final String? linkedLoan;
  @JsonKey(name: "sizeOfFleet")
  final String? sizeOfFleet;
  @JsonKey(name: "npaIndicatorDpd")
  final dynamic? npaIndicatorDpd;
  @JsonKey(name: "maxAge12mon")
  final String? maxAge12mon;
  @JsonKey(name: "maxDpd")
  final String? maxDpd;
  @JsonKey(name: "maxAge6mon")
  final String? maxAge6mon;
  @JsonKey(name: "maxAge")
  final String? maxAge;
  @JsonKey(name: "cd")
  final dynamic? cd;
  @JsonKey(name: "disposalFlag")
  final String? disposalFlag;
  @JsonKey(name: "childContract")
  final dynamic? childContract;
  @JsonKey(name: "parentContract")
  final dynamic? parentContract;
  @JsonKey(name: "refinanceAmount")
  final dynamic? refinanceAmount;
  @JsonKey(name: "contractType")
  final dynamic? contractType;
  @JsonKey(name: "applicationDate")
  final String? applicationDate;
  @JsonKey(name: "applicationNumber")
  final String? applicationNumber;
  @JsonKey(name: "acctIrr")
  final dynamic? acctIrr;
  @JsonKey(name: "finAmount")
  final String? finAmount;
  @JsonKey(name: "finCharge")
  final String? finCharge;
  @JsonKey(name: "wserialNo")
  final String? wserialNo;
  @JsonKey(name: "remainingSoh")
  final dynamic? remainingSoh;
  @JsonKey(name: "minimumInstalment")
  final String? minimumInstalment;
  @JsonKey(name: "badDept")
  final String? badDept;
  @JsonKey(name: "childLoanSoh")
  final dynamic? childLoanSoh;
  @JsonKey(name: "childLoanTenure")
  final dynamic? childLoanTenure;
  @JsonKey(name: "childLoanLstdate")
  final dynamic? childLoanLstdate;
  @JsonKey(name: "childLoanLstRcptdt")
  final dynamic? childLoanLstRcptdt;
  @JsonKey(name: "childLoanFinAmount")
  final dynamic? childLoanFinAmount;
  @JsonKey(name: "numberOfInstalmentPendingInTheChildLoan")
  final dynamic? numberOfInstalmentPendingInTheChildLoan;
  @JsonKey(name: "cdChildLoan")
  final dynamic? cdChildLoan;
  @JsonKey(name: "aadharCardNo")
  final dynamic? aadharCardNo;
  @JsonKey(name: "panCardNo")
  final dynamic? panCardNo;
  @JsonKey(name: "drivingLicenceNo")
  final dynamic? drivingLicenceNo;
  @JsonKey(name: "passportNo")
  final dynamic? passportNo;
  @JsonKey(name: "voterIdNo")
  final String? voterIdNo;
  @JsonKey(name: "gstNo")
  final dynamic? gstNo;
  @JsonKey(name: "idProofName")
  final String? idProofName;
  @JsonKey(name: "idProofNumber")
  final String? idProofNumber;
  @JsonKey(name: "addrProofNumber")
  final String? addrProofNumber;
  @JsonKey(name: "communicationFlag")
  final String? communicationFlag;
  @JsonKey(name: "ageCntDpd")
  final dynamic? ageCntDpd;
  @JsonKey(name: "otstdAfcChr")
  final String? otstdAfcChr;
  @JsonKey(name: "coApplicantFlag")
  final String? coApplicantFlag;
  @JsonKey(name: "guarantorFlag")
  final String? guarantorFlag;
  @JsonKey(name: "astCategory")
  final String? astCategory;
  @JsonKey(name: "make")
  final String? make;
  @JsonKey(name: "energy")
  final String? energy;
  @JsonKey(name: "misGroupMm")
  final String? misGroupMm;
  @JsonKey(name: "misProduct")
  final String? misProduct;
  @JsonKey(name: "misSubProduct")
  final String? misSubProduct;
  @JsonKey(name: "astStype")
  final String? astStype;
  @JsonKey(name: "oem")
  final String? oem;
  @JsonKey(name: "execDesignation")
  final dynamic? execDesignation;
  @JsonKey(name: "execDeptName")
  final dynamic? execDeptName;
  @JsonKey(name: "execSapCode")
  final dynamic? execSapCode;
  @JsonKey(name: "execDivision")
  final dynamic? execDivision;
  @JsonKey(name: "yearOfMfr")
  final String? yearOfMfr;
  @JsonKey(name: "registrationTypeUsage")
  final String? registrationTypeUsage;
  @JsonKey(name: "religion")
  final dynamic? religion;
  @JsonKey(name: "existingCkycNumber")
  final dynamic? existingCkycNumber;
  @JsonKey(name: "aggregatorName")
  final dynamic? aggregatorName;
  @JsonKey(name: "txnAmt")
  final dynamic? txnAmt;
  @JsonKey(name: "txnAmt12Mon")
  final dynamic? txnAmt12Mon;
  @JsonKey(name: "customerName")
  final dynamic? customerName;
  @JsonKey(name: "debitAccountNo")
  final dynamic? debitAccountNo;
  @JsonKey(name: "bankName")
  final dynamic? bankName;
  @JsonKey(name: "beneficiaryName")
  final dynamic? beneficiaryName;
  @JsonKey(name: "bankAccount")
  final dynamic? bankAccount;
  @JsonKey(name: "applicantAddress")
  final String? applicantAddress;
  @JsonKey(name: "kycDocuments")
  final dynamic? kycDocuments;
  @JsonKey(name: "kycDueOn")
  final dynamic? kycDueOn;
  @JsonKey(name: "assetDeployment")
  final dynamic? assetDeployment;
  @JsonKey(name: "assetOwnership")
  final dynamic? assetOwnership;
  @JsonKey(name: "captiveProof")
  final dynamic? captiveProof;
  @JsonKey(name: "nameOfCompany")
  final dynamic? nameOfCompany;
  @JsonKey(name: "specialProfile")
  final dynamic? specialProfile;
  @JsonKey(name: "typeOfBusinessPremise")
  final dynamic? typeOfBusinessPremise;
  @JsonKey(name: "uid")
  final dynamic? uid;
  @JsonKey(name: "moratoriumCharges")
  final dynamic? moratoriumCharges;
  @JsonKey(name: "deductions")
  final dynamic? deductions;
  @JsonKey(name: "assetClassification")
  final dynamic? assetClassification;
  @JsonKey(name: "conveyanceCharges")
  final dynamic? conveyanceCharges;
  @JsonKey(name: "craCharges")
  final dynamic? craCharges;
  @JsonKey(name: "customerEligibility")
  final dynamic? customerEligibility;
  @JsonKey(name: "exShowroomPrice")
  final dynamic? exShowroomPrice;
  @JsonKey(name: "loanVertical")
  final dynamic? loanVertical;
  @JsonKey(name: "otherCharges")
  final dynamic? otherCharges;
  @JsonKey(name: "outstandingAfcCharges")
  final dynamic? outstandingAfcCharges;
  @JsonKey(name: "outstandingConvenienceCharges")
  final dynamic? outstandingConvenienceCharges;
  @JsonKey(name: "outstandingCraCharges")
  final dynamic? outstandingCraCharges;
  @JsonKey(name: "outstandingMoratoriumCharges")
  final dynamic? outstandingMoratoriumCharges;
  @JsonKey(name: "outstandingOtherCharges")
  final dynamic? outstandingOtherCharges;
  @JsonKey(name: "eligibilityReason")
  final dynamic? eligibilityReason;
  @JsonKey(name: "amtDue12MonChildLoan")
  final dynamic? amtDue12MonChildLoan;
  @JsonKey(name: "amtDue12Mon")
  final dynamic? amtDue12Mon;
  @JsonKey(name: "terminationLossFlag")
  final dynamic? terminationLossFlag;
  @JsonKey(name: "dpdAfterRepoRelease")
  final dynamic? dpdAfterRepoRelease;
  @JsonKey(name: "maxAge1260Mon")
  final dynamic? maxAge1260Mon;
  @JsonKey(name: "npaDedupeInd")
  final dynamic? npaDedupeInd;
  @JsonKey(name: "suitFiledFlag")
  final dynamic? suitFiledFlag;
  @JsonKey(name: "regLocation")
  final dynamic? regLocation;
  @JsonKey(name: "invValue")
  final String? invValue;
  @JsonKey(name: "customerGstinNo")
  final dynamic? customerGstinNo;
  @JsonKey(name: "manufactMonYear")
  final dynamic? manufactMonYear;
  @JsonKey(name: "childLoanTxnAmt12Mon")
  final dynamic? childLoanTxnAmt12Mon;
  @JsonKey(name: "assetCost")
  final String? assetCost;
  @JsonKey(name: "poclOdAmount")
  final dynamic? poclOdAmount;
  @JsonKey(name: "vehiclesFundedEarlier")
  final dynamic? vehiclesFundedEarlier;
  @JsonKey(name: "avgTxnAmt12Mon")
  final dynamic? avgTxnAmt12Mon;
  @JsonKey(name: "childLoanAvgTxnAmt12Mon")
  final dynamic? childLoanAvgTxnAmt12Mon;
  @JsonKey(name: "finAmountActive")
  final dynamic? finAmountActive;
  @JsonKey(name: "apiRefreshDate")
  final dynamic? apiRefreshDate;
  @JsonKey(name: "addressDetails")
  final List<AddressDetails>? addressDetails;

  CustomerDetails ({
    this.hpaNo,
    this.npaInd,
    this.name,
    this.bill1,
    this.refinance,
    this.age,
    this.emailId,
    this.maxAgePrvmon,
    this.odAmount,
    this.branchName,
    this.soh,
    this.sohDt,
    this.lstRcptdt,
    this.tenure,
    this.regno,
    this.engno,
    this.chsno,
    this.accIrr,
    this.lstRcptno,
    this.rcptType,
    this.prdcty,
    this.afcReceivable,
    this.afcReceived,
    this.futcnt,
    this.acctYyyymm,
    this.misSector,
    this.busVertical,
    this.busVerticalName,
    this.collVertical,
    this.assetCd,
    this.lstdate,
    this.instCd,
    this.clusterId,
    this.mktgExec,
    this.sector,
    this.lossBooked,
    this.hpaDate,
    this.status,
    this.latestRepoReleaseDt,
    this.latestBadDeptDt,
    this.repo,
    this.repoRelese,
    this.numberOfInstalmentPending,
    this.mobileNo,
    this.roleInExistingContract,
    this.subStatusDesc,
    this.entityType,
    this.contractStatus,
    this.parentLoanRepaymentAccount,
    this.kycApplicable,
    this.gender,
    this.dateOfBirth,
    this.maritalStatus,
    this.constitution,
    this.preferedLanguage,
    this.customerSegment,
    this.customerIndustry,
    this.numOfChildrenOrPartners,
    this.educationalQualification,
    this.noOfDependents,
    this.noOfEarningMembers,
    this.customerCode,
    this.incomeSource,
    this.totalLoanAccountLinked,
    this.linkedLoan,
    this.sizeOfFleet,
    this.npaIndicatorDpd,
    this.maxAge12mon,
    this.maxDpd,
    this.maxAge6mon,
    this.maxAge,
    this.cd,
    this.disposalFlag,
    this.childContract,
    this.parentContract,
    this.refinanceAmount,
    this.contractType,
    this.applicationDate,
    this.applicationNumber,
    this.acctIrr,
    this.finAmount,
    this.finCharge,
    this.wserialNo,
    this.remainingSoh,
    this.minimumInstalment,
    this.badDept,
    this.childLoanSoh,
    this.childLoanTenure,
    this.childLoanLstdate,
    this.childLoanLstRcptdt,
    this.childLoanFinAmount,
    this.numberOfInstalmentPendingInTheChildLoan,
    this.cdChildLoan,
    this.aadharCardNo,
    this.panCardNo,
    this.drivingLicenceNo,
    this.passportNo,
    this.voterIdNo,
    this.gstNo,
    this.idProofName,
    this.idProofNumber,
    this.addrProofNumber,
    this.communicationFlag,
    this.ageCntDpd,
    this.otstdAfcChr,
    this.coApplicantFlag,
    this.guarantorFlag,
    this.astCategory,
    this.make,
    this.energy,
    this.misGroupMm,
    this.misProduct,
    this.misSubProduct,
    this.astStype,
    this.oem,
    this.execDesignation,
    this.execDeptName,
    this.execSapCode,
    this.execDivision,
    this.yearOfMfr,
    this.registrationTypeUsage,
    this.religion,
    this.existingCkycNumber,
    this.aggregatorName,
    this.txnAmt,
    this.txnAmt12Mon,
    this.customerName,
    this.debitAccountNo,
    this.bankName,
    this.beneficiaryName,
    this.bankAccount,
    this.applicantAddress,
    this.kycDocuments,
    this.kycDueOn,
    this.assetDeployment,
    this.assetOwnership,
    this.captiveProof,
    this.nameOfCompany,
    this.specialProfile,
    this.typeOfBusinessPremise,
    this.uid,
    this.moratoriumCharges,
    this.deductions,
    this.assetClassification,
    this.conveyanceCharges,
    this.craCharges,
    this.customerEligibility,
    this.exShowroomPrice,
    this.loanVertical,
    this.otherCharges,
    this.outstandingAfcCharges,
    this.outstandingConvenienceCharges,
    this.outstandingCraCharges,
    this.outstandingMoratoriumCharges,
    this.outstandingOtherCharges,
    this.eligibilityReason,
    this.amtDue12MonChildLoan,
    this.amtDue12Mon,
    this.terminationLossFlag,
    this.dpdAfterRepoRelease,
    this.maxAge1260Mon,
    this.npaDedupeInd,
    this.suitFiledFlag,
    this.regLocation,
    this.invValue,
    this.customerGstinNo,
    this.manufactMonYear,
    this.childLoanTxnAmt12Mon,
    this.assetCost,
    this.poclOdAmount,
    this.vehiclesFundedEarlier,
    this.avgTxnAmt12Mon,
    this.childLoanAvgTxnAmt12Mon,
    this.finAmountActive,
    this.apiRefreshDate,
    this.addressDetails,
  });

  factory CustomerDetails.fromJson(Map<String, dynamic> json) {
    return _$CustomerDetailsFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CustomerDetailsToJson(this);
  }
}

@JsonSerializable()
class AddressDetails {
  @JsonKey(name: "pinCode")
  final String? pinCode;
  @JsonKey(name: "townOrCityOrVillage")
  final String? townOrCityOrVillage;
  @JsonKey(name: "addressType")
  final String? addressType;
  @JsonKey(name: "taluk")
  final String? taluk;
  @JsonKey(name: "district")
  final String? district;
  @JsonKey(name: "state")
  final String? state;

  AddressDetails ({
    this.pinCode,
    this.townOrCityOrVillage,
    this.addressType,
    this.taluk,
    this.district,
    this.state,
  });

  factory AddressDetails.fromJson(Map<String, dynamic> json) {
    return _$AddressDetailsFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$AddressDetailsToJson(this);
  }
}


