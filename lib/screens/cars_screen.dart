import 'package:flutter/material.dart';
import '../locator.dart';
import '../models/car_model.dart';
import '../repositories/cars_repository.dart';

class CarsScreen extends StatefulWidget {
  const CarsScreen({super.key});

  @override
  State<CarsScreen> createState() => _CarsScreenState();
}

class _CarsScreenState extends State<CarsScreen> {
  final _repository = getIt<CarsRepository>();
  final _controller = TextEditingController();
  List<Car> _cars = [];
  bool _loading = false;

  void _search() async {
    if (_controller.text.isEmpty) return;
    
    // Скрываем клавиатуру перед поиском
    FocusScope.of(context).unfocus();
    
    setState(() {
      _loading = true;
      _cars = [];
    });
    
    try {
      final results = await _repository.fetchCars(_controller.text);
      setState(() {
        _cars = results;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Поиск авто')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Например: Toyota, BMW, Ford',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    ),
                    onSubmitted: (_) => _search(), // Поиск по нажатию "Enter"
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.search, size: 30),
                  onPressed: _search,
                ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _cars.isEmpty
                    ? const Center(child: Text('Введите марку и нажмите поиск'))
                    : ListView.builder(
                        itemCount: _cars.length,
                        itemBuilder: (context, i) {
                          final car = _cars[i];
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            child: ListTile(
                              title: Text('${car.make.toUpperCase()} ${car.model.toUpperCase()}'),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 5),
                                  Text('Год выпуска: ${car.year}'),
                                  Text('Двигатель: ${car.displacement}L | Цилиндров: ${car.cylinders}'),
                                  Text('Класс: ${car.vehicleClass} | Привод: ${car.drive}'),
                                ],
                              ),
                              isThreeLine: true,
                              trailing: Chip(
                                label: Text(car.fuelType.toUpperCase()),
                                backgroundColor: Colors.blue.shade50,
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}