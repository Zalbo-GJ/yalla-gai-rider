import 'location_entity.dart';

import 'car.dart';
import 'driver.dart';

class RideOffer {
  final String name;
  final LocationEntity driverLocation;
  final Driver driverDetail;
  final CarDetails carDetails;

  RideOffer({
    required this.driverDetail,
    required this.name,
    required this.driverLocation,
    required this.carDetails,
  });
}

