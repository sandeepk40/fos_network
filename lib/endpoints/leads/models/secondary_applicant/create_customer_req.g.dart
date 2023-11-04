// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_customer_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCustomerReq _$CreateCustomerReqFromJson(Map<String, dynamic> json) =>
    CreateCustomerReq(
      firstName: json['firstName'] as String,
      middleName: json['middleName'] as String? ?? "",
      lastName: json['lastName'] as String,
      mobileNumber: json['mobileNumber'] as String,
      gender: json['gender'] as String,
      isFinancialIncomeIncluded: json['isFinancialIncomeIncluded'] as bool?,
      customerType: json['customerType'] as String,
    );

Map<String, dynamic> _$CreateCustomerReqToJson(CreateCustomerReq instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'mobileNumber': instance.mobileNumber,
      'gender': instance.gender,
      'isFinancialIncomeIncluded': instance.isFinancialIncomeIncluded,
      'customerType': instance.customerType,
    };
