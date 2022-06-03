import 'location_entity.dart';

class RideRequest {
  final String name;
  final String profilePicture;
  final LocationEntity userPickUpLocation;
  final LocationEntity userDropLocation;

  RideRequest({
    required this.name,
    required this.profilePicture,
    required this.userPickUpLocation,
    required this.userDropLocation
  });
}
