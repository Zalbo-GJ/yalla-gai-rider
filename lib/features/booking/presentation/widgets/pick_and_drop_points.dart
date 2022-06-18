import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'vertical_dotted_line.dart';

import '../../../../core/utils/colors.dart';
import '../../domain/entity/ride_request.dart';

pickAndDropPoints(context, RideRequest rideRequest, double? hPadding ) {
  return Column(
    children: [
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.6,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                    border: Border.all(
                      color: primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(7)),
                child: Center(
                    child: Text("A",
                        style: Theme.of(context).textTheme.bodySmall))),
            Text(rideRequest.userPickUpLocation.locationText,
                style: Theme.of(context).textTheme.bodySmall)
          ],
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: hPadding ?? 14.w, vertical: 5),
        child: const Align(
            alignment: Alignment.centerLeft,
            child: VerticalDottedLine(height: 40)),
      ),
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.6,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                    color: primaryColor,
                    border: Border.all(
                      color: primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(7)),
                child: Center(
                    child: Text("B",
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: white)))),
            Text(rideRequest.userDropLocation.locationText,
                style: Theme.of(context).textTheme.bodySmall)
          ],
        ),
      ),
    ],
  );
}
