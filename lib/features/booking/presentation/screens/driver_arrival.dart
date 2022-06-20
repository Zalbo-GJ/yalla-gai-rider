import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import '../../../../core/utils/images.dart';
import '../../../../core/utils/phone_url_luncher.dart';
import '../../domain/entity/location_entity.dart';
import 'dart:math' show atan2, cos, sin, sqrt, pi;

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/dialog_with_image_builder.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/get_polyline_points.dart';
import '../../domain/entity/car.dart';
import '../../domain/entity/driver.dart';
import '../../domain/entity/ride_offer.dart';
import '../../domain/entity/ride_request.dart';
import '../widgets/arrived_to_destination.dart';
import '../widgets/circle_button_with_icon.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/emergency_alert.dart';
import '../widgets/home_drawer_holder.dart';
import '../widgets/pick_and_drop_points.dart';
import 'package:url_launcher/url_launcher.dart';

class DriverArrival extends StatelessWidget {
  // RideRequest rideRequest;
  // RideOffer rideOffer;
  DriverArrival({
    Key? key,
    // required this.rideRequest,
    // required this.rideOffer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawerScrimColor: Colors.transparent,
        drawer: CustomDrawer(),
        body: DriverArrivalScaffold());
  }
}

class DriverArrivalScaffold extends StatefulWidget {
  // RideRequest rideRequest;
  // RideOffer rideOffer;
  DriverArrivalScaffold({
    Key? key,
    // required this.rideRequest,
    // required this.rideOffer,
  }) : super(key: key);

  @override
  _DriverArrivalScaffoldState createState() => _DriverArrivalScaffoldState();
}

class _DriverArrivalScaffoldState extends State<DriverArrivalScaffold> {
  Completer<GoogleMapController> _controller = Completer();
  PolylinePoints polylinePoints = PolylinePoints();
  List<LatLng> dirverToUserRoute = [];
  List<LatLng> sourceToDestinationRoute = [];

  int _selectedRadio = 1;

  BitmapDescriptor driverPositionIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor userPickUpPointIcon = BitmapDescriptor.defaultMarker;

  BitmapDescriptor sourceIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor destinationIcon = BitmapDescriptor.defaultMarker;

  bool _isExpanded = false;
  bool _orderDetailEnabled = false;
  bool _driverArrived = false;
  bool _rideFinished = false;

  @override
  void initState() {
    super.initState();
    setSourceAndDestinationIcons();
    getPolylineBetweenTwoPoints(
        LatLng(rideOffer.driverLocation.latitude,
            rideOffer.driverLocation.longitude),
        LatLng(
          rideRequest.userPickUpLocation.latitude,
          rideRequest.userPickUpLocation.longitude,
        ),
        setState,
        dirverToUserRoute,
        polylinePoints);
    getPolylineBetweenTwoPoints(
        LatLng(rideRequest.userPickUpLocation.latitude,
            rideRequest.userPickUpLocation.longitude),
        LatLng(
          rideRequest.userDropLocation.latitude,
          rideRequest.userDropLocation.longitude,
        ),
        setState,
        sourceToDestinationRoute,
        polylinePoints);
    Timer(const Duration(seconds: 2), () async {
      setState(() {
        _driverArrived = true;
      });
      await Future.delayed(const Duration(seconds: 1));
    });
    Timer(const Duration(seconds: 4), () async {
      setState(() {
        _rideFinished = true;
      });
      dialogWithImageBuilder(
          context: context,
          image: celebratePeople,
          textWidget: Column(children: [
            Text("Congratulations! ",
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontFamily: "Plus Jakarta Sans",
                    fontWeight: FontWeight.bold,
                    color: primaryColor)),
            Text("You have reached your destination.",
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontFamily: "Plus Jakarta Sans",
                      fontWeight: FontWeight.bold,
                    )),
            const Gap(),
            Text("See you on the next trip.",
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontFamily: "Plus Jakarta Sans",
                    fontWeight: FontWeight.bold,
                    color: grey.withOpacity(0.8))),
          ]),
          successText: "Congratulations! You have reached your destination.",
          buttonText: "Show Invoice",
          showButtonInside: true,
          onPressed: () {
            context.pop();
            showArrivedToDestination(context, rideOffer, rideRequest);
          });
    });
  }

  double computeHeading(
      double fromLat, double fromLng, double toLat, double toLng) {
    double dLng = toLng - fromLng;
    double y = sin(dLng) * cos(toLat);
    double x =
        cos(fromLat) * sin(toLat) - sin(fromLat) * cos(toLat) * cos(dLng);
    double heading = atan2(y, x);
    return (heading * 180 / pi + 360) % 360;
  }

  void setSourceAndDestinationIcons() async {
    driverPositionIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), carMarkerIcon);
    userPickUpPointIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), userPickUpPointMarker);
    sourceIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), locationAMarker);
    destinationIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), locationBMarker);

    setState(() {});
  }

  RideRequest rideRequest = RideRequest(
    name: "John Doe",
    profilePicture:
        "https://th.bing.com/th/id/R.b37449e1b72e11ff5dd8107308207fd3?rik=vb9G3NWALO1Hdw&pid=ImgRaw&r=0",
    userPickUpLocation: LocationEntity(
      locationText: "Amman, Jordan",
      latitude: 31.9466,
      longitude: 35.9450,
      streetName: null,
    ),
    userDropLocation: LocationEntity(
      locationText: "Irbid, Jordan",
      latitude: 32.5550,
      longitude: 35.7497,
      streetName: null,
    ),
  );

  RideOffer rideOffer = RideOffer(
    driverDetail: Driver(
      name: "Jane Smith",
      rating: 4.8,
      profilePicture:
          "https://www.crushpixel.com/big-static7/preview4/car-driver-125899.jpg",
    ),
    name: "Jane Smith",
    driverLocation: LocationEntity(
      locationText: "Amman, Jordan",
      latitude: 31.98566,
      longitude: 35.94550,
      streetName: null,
    ),
    carDetails: CarDetails(
      plateNumber: "HSQ 23432 XK",
      color: "Black",
      name: "Toyota Corolla",
      model: "2022",
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            initialCameraPosition: CameraPosition(
              target: LatLng(rideOffer.driverLocation.latitude,
                  rideOffer.driverLocation.longitude),
              zoom: 14,
            ),
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            markers: {
              Marker(
                  markerId: MarkerId('source driver'),
                  rotation: _driverArrived
                      ? 0.0
                      : computeHeading(
                          rideOffer.driverLocation.latitude,
                          rideOffer.driverLocation.longitude,
                          rideRequest.userPickUpLocation.latitude,
                          rideRequest.userPickUpLocation.longitude,
                        ),
                  position: _driverArrived
                      ? LatLng(
                          rideRequest.userPickUpLocation.latitude,
                          rideRequest.userPickUpLocation.longitude,
                        )
                      : LatLng(rideOffer.driverLocation.latitude,
                          rideOffer.driverLocation.longitude),
                  icon: _driverArrived ? sourceIcon : driverPositionIcon),
              Marker(
                  markerId: MarkerId('destination user marker'),
                  position: _driverArrived
                      ? LatLng(
                          rideRequest.userDropLocation.latitude,
                          rideRequest.userDropLocation.longitude,
                        )
                      : LatLng(
                          rideRequest.userPickUpLocation.latitude,
                          rideRequest.userPickUpLocation.longitude,
                        ),
                  icon: _driverArrived ? destinationIcon : userPickUpPointIcon),
            },
            polylines: {
              Polyline(
                  polylineId: PolylineId('route driver-user'),
                  color: Colors.black,
                  width: 5,
                  points: _driverArrived
                      ? sourceToDestinationRoute
                      : dirverToUserRoute),
            },
          ),
          const HomeDrawerHolder(),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              !_isExpanded
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        margin: const EdgeInsets.only(top: 10),
                        width: 100.w,
                        height:7.h,
                        decoration: BoxDecoration(
                          color: grey.withOpacity(0.5),
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                        ),
                        child: Center(child: Text("Your Driver is here!")),
                      ),
                    )
                  : Gap(h: 0),
              SlidingUpPanel(
                minHeight: MediaQuery.sizeOf(context).height * 0.35,
                maxHeight: MediaQuery.sizeOf(context).height * 0.8,
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                margin: const EdgeInsets.symmetric(horizontal: 20.0),
                onPanelSlide: (pos) {
                  if (pos > 0.5) {
                    setState(() {
                      _isExpanded = true;
                    });
                  } else if (pos < 0.5) {
                    setState(() {
                      _isExpanded = false;
                    });
                  }
                },
                panelBuilder: (ScrollController sc) => _buildBottomSheet(sc),
                // borderRadius: const BorderRadius.only(
                //   topLeft: Radius.circular(20.0),
                //   topRight: Radius.circular(20.0),
                // ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet(ScrollController sc) {
    return SingleChildScrollView(
      controller: sc,
      child: Column(
        children: [
          _isExpanded
              ? const Icon(Icons.keyboard_arrow_down_rounded, size: 36)
              : const Icon(Icons.keyboard_arrow_up_rounded, size: 36),

          Text(_driverArrived ? "Have A Safe Journey" : 'Driver is Arriving',
              style: Theme.of(context).textTheme.bodyLarge),
          Divider(indent: 20, endIndent: 20, color: black.withOpacity(0.2)),

          if (!_driverArrived)
            Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              const Icon(Icons.timer_outlined),
              Text('Driver will arrive to you in 5 Minutes',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontWeight: FontWeight.bold)),
            ]),

          Gap(h: 2.h),
          (!_isExpanded) ? DiminishedView() : ExpandedView()

          // Add your content here
        ],
      ),
    );
  }

  Widget ExpandedView() {
    return Column(children: [
      CircleAvatar(
          minRadius: 60,
          backgroundImage: NetworkImage(
            rideOffer.driverDetail.profilePicture,
          )),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(rideOffer.driverDetail.name,
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontFamily: "Plus Jakarta Sans",
                  fontWeight: FontWeight.bold)),
          Gap(w: 2.w),
          IconButton(
            icon: const Icon(Icons.info),
            color: grey,
            onPressed: () {
              context.push(path.driverDetails);
            },
          ),
          Gap(w: 2.w),
        ],
      ),
      Divider(indent: 20, endIndent: 20, color: black.withOpacity(0.2)),
      Gap(h: 1.h),
      Container(
        width: 20.w,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.star,
              color: primaryColor,
            ),
            Text("${rideOffer.driverDetail.rating}",
                style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
      Gap(h: 2.h),
      Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildTextWithGap(context, "Car Type:", rideOffer.carDetails.name),
        ],
      ),
      Divider(indent: 20, endIndent: 20, color: black.withOpacity(0.2)),
      Gap(h: 2.h),
      if (!_orderDetailEnabled)
        InkWell(
          onTap: () {
            setState(() {
              _orderDetailEnabled = true;
            });
          },
          child: Container(
              width: 50.w,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  border: Border.all(
                    color: grey,
                  ),
                  borderRadius: BorderRadius.circular(16)),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(Icons.description_sharp, color: primaryColor),
                    Text("Order Details",
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: primaryColor))
                  ])),
        )
      else
        pickAndDropPoints(context, rideRequest, null),
      Gap(h: 2.h),
      Divider(indent: 20, endIndent: 20, color: black.withOpacity(0.2)),
      Gap(h: 2.h),
      Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        CircleButton(
            icon: Icons.phone_in_talk_sharp,
            backgroundColor: primaryColor,
            onTap: () {
              callPhoneNumber("251961088592");
            }),
        CircleButton(
            icon: Icons.message_outlined,
            backgroundColor: secondaryColor,
            onTap: () {
              context.push(path.chat);
            }),
        CircleButton(
            icon: Icons.cancel_outlined,
            backgroundColor: Colors.red,
            onTap: () {
              _showBottomSheet();
            }),
      ])
    ]);
  }

  Widget _buildTextWithGap(
    BuildContext context,
    String label,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Car Type",
                textAlign: TextAlign.end,
                style: Theme.of(context).textTheme.bodySmall),
            Text("Model:",
                textAlign: TextAlign.end,
                style: Theme.of(context).textTheme.bodySmall),
            Text("Car No:",
                textAlign: TextAlign.end,
                style: Theme.of(context).textTheme.bodySmall),
            Text("Color:",
                textAlign: TextAlign.end,
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        Gap(w: 4.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              rideOffer.carDetails.name,
              textAlign: TextAlign.start,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: primaryColor),
            ),
            Text(
              rideOffer.carDetails.model,
              textAlign: TextAlign.start,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: primaryColor),
            ),
            Text(
              rideOffer.carDetails.plateNumber,
              textAlign: TextAlign.start,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: primaryColor),
            ),
            const CircleAvatar(
              minRadius: 10,
              backgroundColor: black,
            )
          ],
        ),
      ],
    );
  }

  Widget DiminishedView() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
                minRadius: 20,
                backgroundImage:
                    NetworkImage(rideOffer.driverDetail.profilePicture)),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(rideOffer.driverDetail.name,
                          textAlign: TextAlign.start,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(
                                  fontFamily: "Plus Jakarta Sans",
                                  fontWeight: FontWeight.bold)),
                      Text(
                          "${rideOffer.carDetails.name} ${rideOffer.carDetails.model}",
                          textAlign: TextAlign.start,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(
                                  fontSize: 12.sp,
                                  color: primaryColor,
                                  fontFamily: "Plus Jakarta Sans",
                                  fontWeight: FontWeight.bold)),
                    ]),
              ],
            ),
            Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(rideOffer.carDetails.plateNumber,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Plus Jakarta Sans",
                            )),
                  ),
                  Row(children: [
                    Text("Color - ",
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontSize: 12.sp,
                              fontFamily: "Plus Jakarta Sans",
                            )),
                    const CircleAvatar(
                      minRadius: 10,
                      backgroundColor: black,
                    )
                  ])
                ]),
            Gap(h: 2.h),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: primaryColor,
                  ),
                  Text("${rideOffer.driverDetail.rating}",
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
        Gap(
          h: 1.h,
        ),
        Divider(indent: 20, endIndent: 20, color: black.withOpacity(0.2)),
        Gap(
          h: 1.h,
        ),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          CircleButton(
              icon: Icons.phone_in_talk_sharp,
              backgroundColor: primaryColor,
              onTap: () {
                callPhoneNumber("251961088592");
              }),
          CircleButton(
              icon: Icons.message_outlined,
              backgroundColor: secondaryColor,
              onTap: () {
                context.push(path.chat);
              }),
          CircleButton(
              icon: Icons.cancel_outlined,
              backgroundColor: Colors.red,
              onTap: () {
                _showBottomSheet();
              }),
        ])
      ],
    );
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, stateSetter) {
          var radioTextStyle = Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontFamily: "Plus Jakarta Sans",
              fontWeight: FontWeight.w600,
              fontSize: 16.sp);
          return Container(
            decoration: const BoxDecoration(
                color: white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12))),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            height: MediaQuery.sizeOf(context).height * 0.65,
            child: SingleChildScrollView(
              reverse: true,
              child: Column(
                children: [
                  Row(children: [
                    Gap(w: 1.w),
                    IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_outlined),
                        onPressed: () {
                          context.pop();
                        }),
                    Gap(w: 5.w),
                    Text("Cancellation Reason",
                        style: radioTextStyle.copyWith(
                            fontSize: 17.sp, fontWeight: FontWeight.bold))
                  ]),
                  Divider(
                      indent: 20, endIndent: 20, color: black.withOpacity(0.2)),
                  RadioListTile(
                    title: Text("Taking longer than expected",
                        style: radioTextStyle),
                    value: 1,
                    groupValue: _selectedRadio,
                    onChanged: (value) {
                      stateSetter(() {
                        _selectedRadio = value ?? 1;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('Not satisfied with the fair price ',
                        style: radioTextStyle),
                    value: 2,
                    groupValue: _selectedRadio,
                    onChanged: (value) {
                      stateSetter(() {
                        _selectedRadio = value ?? 2;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('Will book to another address',
                        style: radioTextStyle),
                    value: 3,
                    groupValue: _selectedRadio,
                    onChanged: (value) {
                      stateSetter(() {
                        _selectedRadio = value ?? 3;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('Other', style: radioTextStyle),
                    value: 4,
                    groupValue: _selectedRadio,
                    onChanged: (value) {
                      stateSetter(() {
                        _selectedRadio = value ?? 4;
                      });
                    },
                  ),
                  SizedBox(
                    width: 75.w,
                    height: 200,
                    child: TextField(
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(fontFamily: 'Plus Jakarta Sans'),
                      textAlignVertical: TextAlignVertical.top,
                      maxLines: null,
                      minLines: null,
                      expands: true,
                      decoration: InputDecoration(
                        hintText: 'Enter other reason',
                        hintStyle: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(fontFamily: 'Plus Jakarta Sans'),
                        border: const OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Colors.grey.withOpacity(0.2)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Colors.grey.withOpacity(0.2)),
                        ),
                      ),
                    ),
                  ),
                  Gap(h: 2.h),
                  CustomButton(
                      buttonText: 'Submit',
                      width: 45.w,
                      borderRadius: 12,
                      onPressed: () {
                        context.go(path.home);
                      }),
                  Gap(h: 3.h),
                ],
              ),
            ),
          );
        });
      },
    );
  }
}
