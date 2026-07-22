import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../Infra/api/models/vehicle_model.dart';

class VehicleNotifier extends StateNotifier<List<VehicleModel>> {
  VehicleNotifier() : super(VehicleModel.sampleVehicles);

  void add(VehicleModel vehicle) {
    state = [...state, vehicle];
  }

  void update(VehicleModel updated) {
    state = [
      for (final v in state)
        if (v.id == updated.id) updated else v,
    ];
  }

  void delete(String id) {
    state = state.where((v) => v.id != id).toList();
  }

  void setDefault(String id) {
    state = [
      for (final v in state)
        v.copyWith(isDefault: v.id == id),
    ];
  }
}

final vehicleProvider =
    StateNotifierProvider<VehicleNotifier, List<VehicleModel>>((ref) {
  return VehicleNotifier();
});
