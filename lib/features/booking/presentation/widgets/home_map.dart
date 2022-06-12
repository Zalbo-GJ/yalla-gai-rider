import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';
import 'warning_enable_location.dart';

class HomeMap extends StatefulWidget {
  HomeMap({Key? key, this.initLatitude, this.initLongitude}) : super(key: key);
  final double? initLatitude;
  final double? initLongitude;

  @override
  State<HomeMap> createState() => _HomeMapState();
}

class _HomeMapState extends State<HomeMap> {
  Completer<GoogleMapController> _controller = Completer();
  Set<Marker> _markers = {};
  LatLng _currentLocation = LatLng(3.89333, 38.332223);
  List<LatLng> carLocs = [LatLng(3.2333, 38.932223)];
  BitmapDescriptor? _carMarker;

  @override
  void initState() {
    super.initState();
    requestLocationPermissions();
    initializeCarMarker();
  }

  void initializeCarMarker() async {
    _carMarker = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration.empty,
      carMarkerIcon,
    );
  }

  void setCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition();
    if (_controller.isCompleted) {
      final GoogleMapController controller = await _controller.future;
      controller.animateCamera(CameraUpdate.newLatLng(
        LatLng(position.latitude, position.longitude),
      ));
    }
  }

  void requestLocationPermissions() async {
    PermissionStatus status = await Permission.location.request();
    if (status.isGranted) {
    } else {
      showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (BuildContext context) {
          return Container(
            color: Colors.transparent,
            child: Stack(
              children: [
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                  child: Container(
                    color: white.withOpacity(0.2),
                    child: LocationWarning(
                      onCancelPressed: () {
                        Navigator.of(context).pop();
                      },
                      onEnablePressed: () async {
                        await openAppSettings();
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
  }

  Set<Marker> getCarMarkers() {
    return _markers = carLocs.map((latLng) {
      final String index =
          "${latLng.latitude}${latLng.longitude}${latLng.hashCode}";
      return Marker(
        markerId: MarkerId(index),
        position: latLng,
        icon: _carMarker ?? BitmapDescriptor.defaultMarker,
      );
    }).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        child: GoogleMap(
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          initialCameraPosition: CameraPosition(
            target: LatLng(widget.initLatitude ?? 31.9497,
                widget.initLongitude ?? 35.9320),
            zoom: 14.5,
          ),
          onMapCreated: (controller) {
            _controller.complete(controller);
            setCurrentLocation();
            setState(() {
              _markers = getCarMarkers();
            });
          },
          markers: _markers,
        ),
      ),
    );
  }
}
