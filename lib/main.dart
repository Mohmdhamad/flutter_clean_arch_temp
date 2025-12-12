import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_temp/core/database/cache/cache_helper.dart';
import 'package:flutter_temp/features/user/presentation/model_view/user_cubit.dart';
import 'package:flutter_temp/features/user/presentation/view/screen/user_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  CacheHelper().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => UserCubit()..eitherFailureOrUser(1),
        child: UserScreen(),
      ),
    );
  }
}

