import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/divider.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/gap.dart';
import 'package:yalla_gai_enduser/core/utils/colors.dart';
import 'package:yalla_gai_enduser/core/utils/images.dart';
import 'package:yalla_gai_enduser/features/profile/presentation/screen/tips.dart';

class OfferInfo extends StatefulWidget {
  const OfferInfo({super.key});

  @override
  State<OfferInfo> createState() => _OfferInfoState();
}

class _OfferInfoState extends State<OfferInfo> {
  final Info item = Info(
    headerValue1: 'Fair price : ',
    headerValue2: '1.07 JOD',
    expandedValue: 'This is the content of the panel',
    isExpanded: false,
  );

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
        position: LatLng(51.507351, -0.127758),
        icon: pickupIcon,
      ),
      Marker(
        markerId: MarkerId('destination'),
        position: LatLng(51.503324, -0.119543),
        icon: destinationIcon,
      ),
    };

    setState(() {});
  }

// Define initial position (you can change these values to your desired initial position)
  static const cameraPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(title: "Offer Info"),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(5.w),
                child: ExpansionPanelList(
                  elevation: 0,
                  expansionCallback: (int index, bool isExpanded) {
                    setState(() {
                      item.isExpanded = !item.isExpanded;
                    });
                  },
                  children: [
                    ExpansionPanel(
                      backgroundColor: primaryColorDark.withOpacity(0.1),
                      headerBuilder: (BuildContext context, bool isExpanded) {
                        return ListTile(
                          title: Row(
                            children: [
                              Text(
                                item.headerValue1,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                ),
                              ),
                              Text(
                                item.headerValue2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 20.sp,
                                ),
                              )
                            ],
                          ),
                        );
                      },
                      body: Container(
                        padding:
                            EdgeInsets.only(left: 5.w, right: 5.w, bottom: 5.w),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Service Type',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  color: primaryColorDark.withOpacity(0.5),
                                ),
                              ),
                              Gap(
                                h: 1.h,
                              ),
                              Text(
                                'Smart Luxury Vehicle',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Gap(
                                h: 3.h,
                              ),
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Total Fare",
                                        style: TextStyle(
                                          fontSize: 15.sp,
                                          color:
                                              primaryColorDark.withOpacity(0.5),
                                        ),
                                      ),
                                      Gap(
                                        h: 1.h,
                                      ),
                                      Text(
                                        "1.07 JOD",
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    ],
                                  ),
                                  Gap(
                                    w: 10.w,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Including Tax",
                                        style: TextStyle(
                                          fontSize: 15.sp,
                                          color:
                                              primaryColorDark.withOpacity(0.5),
                                        ),
                                      ),
                                      Gap(
                                        h: 1.h,
                                      ),
                                      Text(
                                        "0.05 JOD ( Booking fee 5.20% )",
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              )
                            ]),
                      ),
                      isExpanded: item.isExpanded,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(1.w),
                child: Container(
                  height: 6.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pick up 20:51:23',
                        style: TextStyle(
                          fontSize: 15.sp,
                        ),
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
                ),
              ),
              CustomDivider(),
              Padding(
                padding: EdgeInsets.all(1.w),
                child: Container(
                  height: 6.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pick up 20:51:23',
                        style: TextStyle(
                          fontSize: 15.sp,
                        ),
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
                ),
              ),
              Gap(h: 2.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      children: [
                        Container(
                          child: Column(
                            children: [
                              Text('Duration'),
                              Text('6m 36s'),
                            ],
                          ),
                        ),
                        Gap(
                          w: 3.w,
                        ),
                        Container(
                          child: Column(
                            children: [
                              Text('Distance'),
                              Text('2KM'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(4.w),
                    width: 30.w,
                    decoration: BoxDecoration(
                      color: primaryColorDark.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Column(
                      children: [
                        Text('OrderId'),
                        Text('#______'),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(h: 5.h),
              Container(
                height: 25.h,
                width: 100.w,
                child: GoogleMap(
                  initialCameraPosition: cameraPosition,
                  markers: _markers,
                  zoomControlsEnabled: false,
                  zoomGesturesEnabled: false,
                ),
              ),
              Container(
                padding: EdgeInsets.all(5.w),
                width: 100.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Vehicle & Driver details",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: grey.withOpacity(0.5),
                      ),
                    ),
                    Gap(h: 1.h),
                    Text(
                      "KIA SELTOS 800",
                      style: TextStyle(
                        fontSize: 15.sp,
                      ),
                    ),
                    Text(
                      "PLS 5728",
                      style: TextStyle(
                        fontSize: 15.sp,
                      ),
                    ),
                    Text(
                      "Natalie Clark",
                      style: TextStyle(
                        fontSize: 15.sp,
                      ),
                    ),
                    Gap(h: 2.h),
                    Text(
                      "Partner details",
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: grey.withOpacity(0.5),
                      ),
                    ),
                    Gap(h: 1.h),
                    Text(
                      "YallaGai",
                      style: TextStyle(
                        fontSize: 15.sp,
                      ),
                    ),
                    Text(
                      "+1 (555) 901-2345",
                      style: TextStyle(
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}

class Info {
  String headerValue1;
  String headerValue2;
  String expandedValue;
  bool isExpanded;

  Info(
      {required this.headerValue1,
      required this.headerValue2,
      required this.expandedValue,
      this.isExpanded = false});
}
