import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../data/api_service.dart';
import 'package:dio/dio.dart';
import '../bloc/home_bloc.dart';
import '../bloc/detail_bloc.dart';

final getIt = GetIt.instance;

@InjectableInit()
void configureDependencies() {
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton(() => ApiService(getIt<Dio>()));
  getIt.registerFactory(() => HomeBloc(getIt<ApiService>()));
  getIt.registerFactory(() => DetailBloc(getIt<ApiService>()));
}
