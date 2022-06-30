import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/gap.dart';
import 'package:yalla_gai_enduser/features/booking/presentation/widgets/car_hist_card.dart';
import 'package:yalla_gai_enduser/features/booking/presentation/widgets/driver_stats_card.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/phone_url_luncher.dart';
import '../widgets/circle_button_with_icon.dart';

class DriverDetails extends StatefulWidget {
  DriverDetails({
    Key? key,
  }) : super(key: key);

  @override
  _DriverDetailsState createState() => _DriverDetailsState();
}

class _DriverDetailsState extends State<DriverDetails> {
  @override
  Widget build(BuildContext context) {
    var mediumText = Theme.of(context)
        .textTheme
        .bodySmall!
        .copyWith(fontFamily: "Plus Jakarta Sans", fontWeight: FontWeight.bold);
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Driver Details',
        bottomBorder: false,
      ),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Gap(),
          CircleAvatar(
            radius: 6.h,
            backgroundImage: NetworkImage(
                'https://u4v9n6k3.rocketcdn.me/content/uploads/2021/02/Austin_Daniel.png'),
          ),
          Gap(),
          Text(
            'Daniel Austin',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.black, fontSize: 32, fontWeight: FontWeight.w500),
          ),
          Gap(
            h: 5.h,
          ),
          const Padding(
            padding: EdgeInsets.only(left: 16.0, right: 16),
            child: Divider(),
          ),
          const Gap(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: StatsCard(
              rating: 4.6,
              years: 5,
              trips: 279,
            ),
          ),
          const Gap(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: CarHistory(
              memberSince: 'July 2 2023',
              carModel: 'Mercedes Benz',
              plateNumber: 'HSQ 4736 XK',
            ),
          ),
          const Gap(),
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
          ])
        ]),
      ),
    );
  }
}
