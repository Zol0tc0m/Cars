import 'package:dio/dio.dart';
import '../models/car_model.dart';

class CarsRepository {
  final Dio dio;
  CarsRepository({required this.dio});

  Future<List<Car>> fetchCars(String make) async {
    final response = await dio.get('cars', queryParameters: {'make': make});
    return (response.data as List).map((json) => Car.fromJson(json)).toList();
  }
}