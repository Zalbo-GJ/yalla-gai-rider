import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../domain/entity/ride_offer.dart';
import '../../domain/entity/ride_request.dart';
import 'custom_divider.dart';
import 'pick_and_drop_points.dart';
import 'star_rating.dart';

showArrivedToDestination(
    BuildContext context, RideOffer rideOffer, RideRequest rideRequest) {
  // set up the AlertDialog
  AlertDialog alert = AlertDialog(
    scrollable: true,
    content: SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.83,
      width: MediaQuery.sizeOf(context).width * 0.99,
      child: SingleChildScrollView(
        child: Column(children: [
          Text('Arrived to Destination',
              style: Theme.of(context).textTheme.bodyLarge),
          Divider(indent: 20, endIndent: 20, color: black.withOpacity(0.2)),
          Gap(h: 1.h),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            const Icon(Icons.timer_outlined, color: Colors.blue),
            Text('Dropped before 5 Minutes',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(fontWeight: FontWeight.bold)),
          ]),
          const Gap(),
          CircleAvatar(
              minRadius: 40,
              backgroundImage: NetworkImage(
                rideOffer.driverDetail.profilePicture,
              )),
          const Gap(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(rideOffer.driverDetail.name,
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontFamily: "Plus Jakarta Sans",
                      fontWeight: FontWeight.bold)),
            ],
          ),
          const CustomDivider(),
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
          const Gap(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Car Type",
                      textAlign: TextAlign.end,
                      style: Theme.of(context).textTheme.bodySmall),
                  Text("Plate No:",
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
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: primaryColor.withOpacity(0.1),
                    ),
                    child: Text(
                      rideOffer.carDetails.plateNumber,
                      textAlign: TextAlign.start,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: primaryColor),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(),
          const CustomDivider(),
          pickAndDropPoints(context, rideRequest, 8.w),
          const Gap(),
          Container(
            width: 28.w,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.attach_money_rounded,
                  color: primaryColor,
                ),
                Text("50.00", style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
          Gap(h: 3.h),
          StarRating(),
          Gap(h: 3.h),
          CustomButton(
            buttonText: "Rate Driver",
            borderRadius: 12,
            onPressed: () {
              context.go(path.home);
            },
          )
        ]),
      ),
    ),
  );

  // show the dialog
  showDialog( 
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
