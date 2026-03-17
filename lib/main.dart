import 'package:flutter/material.dart';
import 'locator.dart'; // Импортируем наш файл с настройками
import 'screens/cars_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // Обязательная строка при инициализации зависимостей
  setupLocator(); // Настраиваем GetIt
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car API Finder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const CarsScreen(),
    );
  }
}