import 'package:flutter/material.dart';

import '../controllers/home_controller.dart';
import '../widgets/home_map.dart';
import '../widgets/booking_panel.dart';
import '../widgets/location_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = HomeController();

  @override
  void initState() {
    super.initState();
    controller.loadCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          body: Stack(
            children: [
              HomeMap(
                mapController: controller.mapController,
              ),

              LocationButton(
                onPressed: () {
                  controller.loadCurrentLocation();
                },
              ),

              const BookingPanel(),
            ],
          ),
        );
      },
    );
  }
}
