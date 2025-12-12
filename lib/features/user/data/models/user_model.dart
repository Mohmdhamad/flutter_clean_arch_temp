import 'package:flutter_temp/core/database/api/end_ponits.dart';
import 'package:flutter_temp/features/user/data/models/sub_model/address_model.dart';
import 'package:flutter_temp/features/user/data/models/sub_model/company_model.dart';
import 'package:flutter_temp/features/user/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final int id;
  final String username;
  final String website;
  final CompanyModel company;

  UserModel({
    required this.id,
    required super.name,
    required super.phone,
    required super.email,
    required super.address,
    required this.username,
    required this.company,
    required this.website,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json[ApiKey.id],
      name: json[ApiKey.name],
      phone: json[ApiKey.phone],
      email: json[ApiKey.email],
      address: AddressModel.fromJson(json[ApiKey.address]),
      username: json[ApiKey.username],
      company: CompanyModel.fromJson(json[ApiKey.company]),
      website: json[ApiKey.website],
    );
  }
  Map<String,dynamic> toJson(){
    return {
      ApiKey.id: id,
      ApiKey.name: name,
      ApiKey.email: email,
      ApiKey.phone: phone,
      ApiKey.username: username,
      ApiKey.website: website,
      ApiKey.company: company,
      ApiKey.address: address,
    };

  }
}
