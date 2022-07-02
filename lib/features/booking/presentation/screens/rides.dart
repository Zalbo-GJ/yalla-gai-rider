import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_enduser/features/booking/presentation/widgets/ride_card.dart';
import '../../../../core/routes/paths.dart' as path;

class RidesPage extends StatefulWidget {
  const RidesPage({super.key});

  @override
  State<RidesPage> createState() => _RidesPageState();
}

class _RidesPageState extends State<RidesPage> {
  final List<Map<String, dynamic>> rides = [
    {
      'pickup': LatLng(37.4219999, -122.0840575),
      'destination': LatLng(37.33182, -122.03118),
      'cameraPosition': CameraPosition(
        target: LatLng(37.4219999, -122.0840575),
        zoom: 14.4746,
      ),
    },
    {
      'pickup': LatLng(40.712776, -74.005974),
      'destination': LatLng(40.748817, -73.985428),
      'cameraPosition': CameraPosition(
        target: LatLng(40.712776, -74.005974),
        zoom: 14.4746,
      ),
    },
    {
      'pickup': LatLng(51.507351, -0.127758),
      'destination': LatLng(51.503324, -0.119543),
      'cameraPosition': CameraPosition(
        target: LatLng(51.507351, -0.127758),
        zoom: 14.4746,
      ),
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Rides",
      ),
      body: ListView.builder(
        itemCount: rides.length,
        itemBuilder: (context, index) {
          return RideCard(
            pickup: rides[index]['pickup'],
            destination: rides[index]['destination'],
            cameraPosition: rides[index]['cameraPosition'],
            onClick: () {
              context.push(path.offerInfo);
            },
          );
        },
      ),
    );
  }
}
