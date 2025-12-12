import 'package:flutter_temp/core/database/api/api_consumer.dart';
import 'package:flutter_temp/core/database/api/end_ponits.dart';
import 'package:flutter_temp/core/params/params.dart';
import 'package:flutter_temp/features/user/data/models/user_model.dart';

class RemoteDataSource {
  final ApiConsumer api;

  RemoteDataSource({required this.api});

  Future <UserModel>getUser(UserParams params) async {
    final response = await api.get('${EndPoint.user}${params.id}');
    return UserModel.fromJson(response);
  }
}
