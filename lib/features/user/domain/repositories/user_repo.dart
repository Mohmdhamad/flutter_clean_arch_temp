import 'package:dartz/dartz.dart';
import 'package:flutter_temp/core/errors/failure.dart';
import 'package:flutter_temp/core/params/params.dart';
import 'package:flutter_temp/features/user/domain/entities/user_entity.dart';

abstract class UserRepository{
  Future<Either<Failure,UserEntity>> getUser({required UserParams params});
}