import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import '../services/location_service.dart';

class HomeController extends ChangeNotifier {
  final MapController mapController = MapController();

  Position? currentPosition;

  bool isLoading = false;

  Future<void> loadCurrentLocation() async {
    isLoading = true;
    notifyListeners();

    currentPosition =
        await LocationService.getCurrentLocation();

    if (currentPosition != null) {
      mapController.move(
        LatLng(
          currentPosition!.latitude,
          currentPosition!.longitude,
        ),
        16,
      );
    }

    isLoading = false;
    notifyListeners();
  }
}
