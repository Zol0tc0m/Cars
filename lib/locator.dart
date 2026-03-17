import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'network/auth_interceptor.dart';
import 'repositories/cars_repository.dart';

final getIt = GetIt.instance;

// ВАЖНО: Вставь свой ключ с api-ninjas.com
const String apiNinjasKey = 'MgAUKat6tYcHhkq02z0DfeEetuPpSTkay4bTIG6F'; 

void setupLocator() {
  // Регистрируем Dio как синглтон
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.api-ninjas.com/v1/',
        connectTimeout: const Duration(seconds: 10),
      ),
    );

    // Добавляем наш интерцептор с токеном
    dio.interceptors.add(AuthInterceptor(apiKey: apiNinjasKey));

    // Добавляем логирование для отладки
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        compact: true,
      ),
    );

    return dio;
  });

  // Регистрируем репозиторий
  getIt.registerLazySingleton<CarsRepository>(
    () => CarsRepository(dio: getIt<Dio>()),
  );
}