import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_enduser/core/utils/colors.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';

import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/get_polyline_points.dart';
import '../../../../core/utils/images.dart';
import '../../domain/entity/location_entity.dart';

class FindDriver extends StatefulWidget {
  final LocationEntity source;
  final LocationEntity destination;

  const FindDriver({
    Key? key,
    required this.source,
    required this.destination,
  }) : super(key: key);

  @override
  _FindDriverState createState() => _FindDriverState();
}

class _FindDriverState extends State<FindDriver> {
  Completer<GoogleMapController> _controller = Completer();
  PolylinePoints polylinePoints = PolylinePoints();
  List<LatLng> routePoints = [];

  BitmapDescriptor sourceIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor destinationIcon = BitmapDescriptor.defaultMarker;
  bool driverFound = false;
  @override
  void initState() {
    super.initState();
    setSourceAndDestinationIcons();
    getPolylineBetweenTwoPoints(
        LatLng(widget.source.latitude, widget.source.longitude),
        LatLng(widget.destination.latitude, widget.destination.longitude),
        setState,
        routePoints,
        polylinePoints);

    Timer(const Duration(seconds: 5), () async {
      setState(() {
        driverFound = true;
      });
      await Future.delayed(const Duration(seconds: 10));
      context.push(path.driverArrival);
    });
  }

  void setSourceAndDestinationIcons() async {
    sourceIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), locationAMarker);
    destinationIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), locationBMarker);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: 75.h,
            child: GoogleMap(
              mapType: MapType.normal,
              initialCameraPosition: CameraPosition(
                target: LatLng(widget.source.latitude, widget.source.longitude),
                zoom: 14,
              ),
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
              markers: {
                Marker(
                    markerId: MarkerId('source'),
                    position: LatLng(
                      widget.source.latitude,
                      widget.source.longitude,
                    ),
                    icon: sourceIcon),
                Marker(
                    markerId: MarkerId('destination'),
                    position: LatLng(
                      widget.destination.latitude,
                      widget.destination.longitude,
                    ),
                    icon: destinationIcon),
              },
              polylines: {
                Polyline(
                    polylineId: PolylineId('route'),
                    color: Colors.black,
                    width: 5,
                    points: routePoints),
              },
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF007880),
                    Color(0xFF066050),
                    Color(0xFF0E3B41),
                  ],
                ),
              ),
              height: 35.h,
              child: Column(
                children: [
                  Container(
                    width: 100.w,
                    child: Stack(
                      alignment: Alignment.center,
                      fit: StackFit.loose,
                      children: [
                        Positioned(
                            right: 0,
                            top: 0,
                            child: Image.asset("assets/images/star.png")),
                        Container(
                          height: 20.w,
                          width: 20.w,
                          child: CircularPercentIndicator(
                              animation: true,
                              animationDuration: 1000,
                              radius: 10.w,
                              lineWidth: 1.w,
                              percent: 1,
                              circularStrokeCap: CircularStrokeCap.round,
                              center: Container(
                                height: 18.w,
                                width: 18.w,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color:
                                            primaryColorDark.withOpacity(0.2),
                                        width: 1.3.w),
                                    color: white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(10.w)),
                                child: Image.asset(
                                  'assets/images/smart_car.png',
                                  width: 15.w,
                                ),
                              ),
                              restartAnimation: true,
                              progressColor: white,
                              backgroundColor: Colors.transparent),
                        ),
                      ],
                    ),
                  ),
                  Gap(h: 5.h),
                  Container(
                    width: 100.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                            top: 0,
                            left: 0,
                            child: Image.asset(
                              "assets/images/star.png",
                              width: 5.w,
                            )),
                        Text(
                          driverFound
                              ? "Finally you got professional driver"
                              : 'Finding the best driver for you',
                          style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(color: Colors.white) ??
                              TextStyle(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30, top: 30),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: CustomButton(
                borderOnly: true,
                buttonText: "Cancel Ride",
                borderRadius: 7,
                width: 60.w,
                onPressed: () {
                  context.pop();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
