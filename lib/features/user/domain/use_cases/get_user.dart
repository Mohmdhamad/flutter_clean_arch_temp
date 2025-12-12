import 'package:dartz/dartz.dart';
import 'package:flutter_temp/core/errors/failure.dart';
import 'package:flutter_temp/core/params/params.dart';
import 'package:flutter_temp/features/user/domain/entities/user_entity.dart';
import 'package:flutter_temp/features/user/domain/repositories/user_repo.dart';

class GetUser{
  UserRepository repository;
  GetUser({required this.repository});
  Future <Either<Failure,UserEntity>>call({required UserParams params}){
    return repository.getUser(params: params);
  }
}