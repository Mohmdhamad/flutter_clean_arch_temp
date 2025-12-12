import 'dart:convert';

import 'package:flutter_temp/core/database/cache/cache_helper.dart';
import 'package:flutter_temp/core/errors/exceptions.dart';
import 'package:flutter_temp/features/user/data/models/user_model.dart';

class LocalDataSource {
  final CacheHelper cache;

  final String key = 'cachedUser';

  LocalDataSource({required this.cache});

  cacheUser(UserModel? userToCache) {
    if (userToCache != null) {
      cache.saveData(key: key, value: json.encode(userToCache.toJson()));
    }else {
      throw CacheException(errorMessage: 'No Internet Connection');
    }
  }
  Future<UserModel> getLastUser(){
    final jsonString = cache.getDate(key: key);
    if(jsonString != null ){
      return Future.value(UserModel.fromJson(json.decode(jsonString)));
    }else{
      throw CacheException(errorMessage: 'No Internet Connection');
    }
  }
}
