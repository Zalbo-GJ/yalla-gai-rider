import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/divider.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/gap.dart';
import 'package:yalla_gai_enduser/core/utils/colors.dart';
import 'package:yalla_gai_enduser/core/utils/images.dart';

class ConnectUs extends StatefulWidget {
  const ConnectUs({super.key});

  @override
  State<ConnectUs> createState() => _ConnectUsState();
}

class _ConnectUsState extends State<ConnectUs> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Connect Us"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Gap(
            h: 5.h,
          ),
          Container(
            height: 30.w,
            width: 30.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.h),
              color: primaryColorDark.withOpacity(0.1),
            ),
            child: Image.asset(
              shareIcon,
              height: 30.w,
              width: 30.w,
            ),
          ),
          Gap(
            h: 5.h,
          ),
          CustomDivider(),
          Gap(
            h: 5.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 20.w,
                width: 20.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.h),
                  border: Border.all(color: primaryColorDark.withOpacity(0.1)),
                ),
                child: Image.asset(
                  whatsappIcon,
                  height: 20.w,
                  width: 20.w,
                ),
              ),
              Container(
                height: 20.w,
                width: 20.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.h),
                  border: Border.all(color: primaryColorDark.withOpacity(0.1)),
                ),
                child: Image.asset(
                  telegramIcon,
                  height: 20.w,
                  width: 20.w,
                ),
              ),
              Container(
                height: 20.w,
                width: 20.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.h),
                  border: Border.all(color: primaryColorDark.withOpacity(0.1)),
                ),
                child: Image.asset(
                  signalIcon,
                  height: 20.w,
                  width: 20.w,
                ),
              ),
              Container(
                height: 20.w,
                width: 20.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.h),
                  border: Border.all(color: primaryColorDark.withOpacity(0.1)),
                ),
                child: Image.asset(
                  instaIcon,
                  height: 20.w,
                  width: 20.w,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
