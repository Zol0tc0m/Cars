class Car {
  final String make;
  final String model;
  final int year;
  final double displacement;
  final String transmission;
  final String fuelType;
  final String drive;
  final String vehicleClass; // Поле "class"
  final int cylinders;

  Car({
    required this.make,
    required this.model,
    required this.year,
    required this.displacement,
    required this.transmission,
    required this.fuelType,
    required this.drive,
    required this.vehicleClass,
    required this.cylinders,
  });

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      make: json['make'] ?? '',
      model: json['model'] ?? '',
      year: json['year'] ?? 0,
      displacement: (json['displacement'] as num?)?.toDouble() ?? 0.0,
      transmission: json['transmission'] == 'a' ? 'Автомат' : 'Механика',
      fuelType: json['fuel_type'] ?? '',
      drive: json['drive'] ?? '',
      vehicleClass: json['class'] ?? '',
      cylinders: json['cylinders'] ?? 0,
    );
  }
}