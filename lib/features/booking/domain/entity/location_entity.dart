class LocationEntity {
  final String locationText;
  final double latitude;
  final double longitude;
  final String? streetName;

  LocationEntity({
    required this.locationText,
    required this.latitude,
    required this.longitude,
    this.streetName,
  });
}
