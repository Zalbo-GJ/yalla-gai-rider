import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';

import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';
import '../../domain/entity/location_entity.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/floating_container.dart';
import '../widgets/home_drawer_holder.dart';
import '../widgets/home_map.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        drawerScrimColor: Colors.transparent,
        drawer: CustomDrawer(),
        body: ScaffoldBody());
  }
}

class ScaffoldBody extends StatelessWidget {
  ScaffoldBody({super.key});
  final List<LocationEntity> recentLocations = [
    LocationEntity(
        locationText: "Petra",
        streetName: "Main Street",
        latitude: 31.9497,
        longitude: 35.8320),
    LocationEntity(
        locationText: "Wadi Rum",
        streetName: "Desert Road",
        latitude: 31.9447,
        longitude: 35.9220),
    LocationEntity(
        locationText: "Amman",
        streetName: "Rainbow Street",
        latitude: 31.9417,
        longitude: 35.9320),
    LocationEntity(
        locationText: "Dead Sea",
        streetName: "Salt Road",
        latitude: 31.947,
        longitude: 35.912320),
    LocationEntity(
        locationText: "Jerash",
        streetName: "Roman Street",
        latitude: 31.9447,
        longitude: 35.9120),
  ];
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        HomeMap(),
        const HomeDrawerHolder(),
        Positioned(
            right: 0,
            bottom: 120,
            child: FloatingContainer(
                title: "Recent Visits",
                child: SizedBox(
                  height: 60,
                  child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return Gap(w: 6.w);
                      },
                      scrollDirection: Axis.horizontal,
                      itemCount: recentLocations.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                            onTap: () {
                              context.push(path.pickUpAdded, extra: {
                                "source": null,
                                "destination": recentLocations[index],
                              });
                            },
                            child: Container(
                                // height: ,
                                padding: const EdgeInsets.all(15),
                                margin: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: white,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black
                                          .withOpacity(0.1), // Shadow color
                                      spreadRadius: 2, // Spread radius
                                      blurRadius: 5, // Blur radius
                                      offset: const Offset(
                                          0, 3), // Offset from the container
                                    ),
                                    BoxShadow(
                                      color: black
                                          .withOpacity(0.1), // Shadow color
                                      spreadRadius: 2, // Spread radius
                                      blurRadius: 5, // Blur radius
                                      offset: const Offset(
                                          3, 0), // Offset from the container
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(locationIcon),
                                    Gap(w: 5.w),
                                    Text(recentLocations[index].locationText,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                  ],
                                )));
                      }),
                ))),
        Padding(
          padding: const EdgeInsets.only(bottom: 30, top: 30),
          child: Align(
              alignment: Alignment.bottomCenter,
              child: CustomButton(
                  buttonText: "Order Now",
                  borderRadius: 12,
                  height: 7.h,
                  width: 60.w,
                  onPressed: () {
                    context.push(path.pickLocation,
                        extra: {"dropOff": false, "source": null});
                  })),
        )
      ],
    );
  }
}
