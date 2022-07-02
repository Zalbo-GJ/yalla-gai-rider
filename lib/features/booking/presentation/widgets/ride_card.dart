import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/divider.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/gap.dart';
import 'package:yalla_gai_enduser/core/utils/colors.dart';
import 'package:yalla_gai_enduser/core/utils/images.dart';

class RideCard extends StatefulWidget {
  final LatLng pickup;
  final LatLng destination;
  final CameraPosition cameraPosition;
  final VoidCallback onClick;
  const RideCard(
      {super.key,
      required this.pickup,
      required this.destination,
      required this.cameraPosition,
      required this.onClick});

  @override
  State<RideCard> createState() => _RideCardState();
}

class _RideCardState extends State<RideCard> {
  // Define initial position (you can change these values to your desired initial position)
  // static const _initialPosition = CameraPosition(
  //   target: LatLng(37.42796133580664, -122.085749655962),
  //   zoom: 14.4746,
  // );

  late BitmapDescriptor pickupIcon;
  late BitmapDescriptor destinationIcon;
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    setCustomMarkerIcons();
  }

  void setCustomMarkerIcons() async {
    pickupIcon = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(devicePixelRatio: 2.5), AIcon);
    destinationIcon = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(devicePixelRatio: 2.5), BIcon);

    _markers = {
      Marker(
        markerId: MarkerId('pickup'),
        position: widget.pickup,
        icon: pickupIcon,
      ),
      Marker(
        markerId: MarkerId('destination'),
        position: widget.destination,
        icon: destinationIcon,
      ),
    };

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(3.w),
      child: GestureDetector(
        onTap: widget.onClick,
        child: Container(
          height: 40.h,
          width: 100.w,
          decoration: BoxDecoration(
            color: secondaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Expanded(
                child: GoogleMap(
                  initialCameraPosition: widget.cameraPosition,
                  markers: _markers,
                  zoomControlsEnabled: false,
                  zoomGesturesEnabled: false,
                ),
              ),
              Container(
                height: 20.h,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '1.34 JOD',
                      style: TextStyle(
                        fontSize: 16.5.sp,
                      ),
                    ),
                    Text(
                      'Friday, 27 September 2023, 20:51 ',
                      style: TextStyle(
                        fontSize: 17.sp,
                      ),
                    ),
                    Gap(h: 1.h),
                    Row(
                      children: [
                        Image.asset(
                          AIcon,
                          height: 20,
                          width: 20,
                        ),
                        Gap(
                          w: 3.w,
                        ),
                        Flexible(
                          child: Text(
                            '2-98/3, Palestine, Israel, 540003, Andhra pradesh, India',
                            style: TextStyle(
                              fontSize: 16.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    CustomDivider(),
                    Row(
                      children: [
                        Image.asset(
                          BIcon,
                          height: 20,
                          width: 20,
                        ),
                        Gap(
                          w: 3.w,
                        ),
                        Flexible(
                          child: Text(
                            '2-98/3, Palestine, Israel, 540003, Andhra pradesh, India',
                            style: TextStyle(
                              fontSize: 16.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
