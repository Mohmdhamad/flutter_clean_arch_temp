import 'package:dartz/dartz.dart';
import 'package:flutter_temp/core/connection/network_info.dart';
import 'package:flutter_temp/core/errors/exceptions.dart';
import 'package:flutter_temp/core/errors/failure.dart';
import 'package:flutter_temp/core/params/params.dart';
import 'package:flutter_temp/features/user/data/data_sources/local_data_source.dart';
import 'package:flutter_temp/features/user/data/data_sources/remote_data_source.dart';
import 'package:flutter_temp/features/user/domain/entities/user_entity.dart';
import 'package:flutter_temp/features/user/domain/repositories/user_repo.dart';

class UserRepositoryImpl implements UserRepository {
  final NetworksInfo networkInfo;
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  UserRepositoryImpl(
  {required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, UserEntity>> getUser({
    required UserParams params,
  }) async {
    if (await networkInfo.isConnected!) {
      try {
        final remoteUser = await remoteDataSource.getUser(params);
        localDataSource.cacheUser(remoteUser);
        return Right(remoteUser);
      } on ServerException catch (e) {
        return Left(Failure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      try {
        final localUser = await localDataSource.getLastUser();
        return Right(localUser);
      } on CacheException catch (e) {
        return Left(Failure(errMessage: e.errorMessage));
      }
    }
  }
}
