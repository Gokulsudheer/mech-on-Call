class VehicleModel {
  const VehicleModel({
    required this.id,
    required this.name,
    required this.registration,
    required this.fuelType,
    required this.vehicleType,
    required this.brand,
    required this.model,
    this.isDefault = false,
  });

  final String id;
  final String name;
  final String registration;
  final String fuelType;
  final String vehicleType;
  final String brand;
  final String model;
  final bool isDefault;

  VehicleModel copyWith({
    String? id,
    String? name,
    String? registration,
    String? fuelType,
    String? vehicleType,
    String? brand,
    String? model,
    bool? isDefault,
  }) {
    return VehicleModel(
      id: id ?? this.id,
      name: name ?? this.name,
      registration: registration ?? this.registration,
      fuelType: fuelType ?? this.fuelType,
      vehicleType: vehicleType ?? this.vehicleType,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  static const List<VehicleModel> sampleVehicles = [
    VehicleModel(
      id: 'v1',
      name: 'Maruti Swift Dzire',
      registration: 'KL 08 AB 1234',
      fuelType: 'Petrol',
      vehicleType: 'Sedan',
      brand: 'Maruti Suzuki',
      model: 'Swift Dzire',
      isDefault: true,
    ),
    VehicleModel(
      id: 'v2',
      name: 'Hyundai Creta',
      registration: 'KL 07 CD 5678',
      fuelType: 'Diesel',
      vehicleType: 'SUV',
      brand: 'Hyundai',
      model: 'Creta',
    ),
    VehicleModel(
      id: 'v3',
      name: 'Honda City',
      registration: 'KL 09 EF 9012',
      fuelType: 'Petrol',
      vehicleType: 'Sedan',
      brand: 'Honda',
      model: 'City',
    ),
  ];
}
