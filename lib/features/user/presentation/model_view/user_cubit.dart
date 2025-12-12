import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_temp/features/user/data/data_sources/remote_data_source.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import '../../../../core/connection/network_info.dart';
import '../../../../core/database/api/dio_consumer.dart';
import '../../../../core/database/cache/cache_helper.dart';
import '../../../../core/params/params.dart';
import '../../data/data_sources/local_data_source.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/use_cases/get_user.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  eitherFailureOrUser(int id) async {
    emit(GetUserLoading());
    final failureOrUser = await GetUser(
      repository: UserRepositoryImpl(
          remoteDataSource: RemoteDataSource(api: DioConsumer(dio: Dio())),
          localDataSource: LocalDataSource(cache: CacheHelper()),
          networkInfo: NetworksInfoImpl(DataConnectionChecker())),
    ).call(
      params: UserParams(
        id: id.toString(),
      ),
    );

    failureOrUser.fold(
          (failure) => emit(GetUserFailure(errMessage: failure.errMessage)),
          (user) => emit(GetUserSuccessfully(user: user)),
    );
  }
}
