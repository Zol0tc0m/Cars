import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  final String apiKey;

  AuthInterceptor({required this.apiKey});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Автоматически добавляем токен (API Key) в заголовки каждого запроса
    options.headers['X-Api-Key'] = apiKey;
    
    // Передаем управление следующему перехватчику
    super.onRequest(options, handler);
  }
}