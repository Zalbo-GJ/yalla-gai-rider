import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/utils/colors.dart';

import '../../../../core/shared_widgets/custom_app_bar.dart';

class Offer extends StatefulWidget {
  const Offer({super.key});

  @override
  State<Offer> createState() => _OfferState();
}

class _OfferState extends State<Offer> {
  String leftSquareArrow = "assets/images/arrow-square-left.svg";
  String giftOffer = "assets/images/gift_offer.svg";
  String divider = "assets/images/divider_icon.svg";
  String exchangeIcon = "assets/images/exch_icon.svg";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Offers"),
      body: Column(
        children: [
         
          const SizedBox(
            height: 32,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 25),
            padding: EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 35,
            ),
            decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(giftOffer),
                SizedBox(
                  width: 60,
                ),
                Text(
                  "1000 Points",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 50,
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: Color.fromRGBO(0, 128, 0, 1),
              foregroundColor: Colors.white,
            ).copyWith(
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
            onPressed: () {},
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Witdraw Ponits',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 70,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Redeem",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
            ),
          ),
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    margin: EdgeInsets.all(12),
                    padding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "1000 Points",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(
                          height: 40,
                        ),
                        // SvgPicture.asset(divider),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(18)),
                          child: Row(children: [
                            SvgPicture.asset(
                              exchangeIcon,
                              width: 12,
                              height: 18,
                            ),
                            SizedBox(
                              width: 18,
                            ),
                            Text(
                              "1 JOD",
                              style: TextStyle(
                                color: white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ]),
                        )
                      ],
                    ),
                  ),
                  Positioned(
                    top: 14,
                    left: 12,
                    child: SvgPicture.asset(
                      divider,
                      color: Colors.grey.shade300,
                    ),
                  )
                ],
              ),
              Stack(
                children: [
                  Container(
                    margin: EdgeInsets.all(12),
                    padding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "1000 Points",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(
                          height: 40,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(18)),
                          child: Row(children: [
                            SvgPicture.asset(
                              exchangeIcon,
                              width: 12,
                              height: 18,
                            ),
                            SizedBox(
                              width: 18,
                            ),
                            Text(
                              "1 JOD",
                              style: TextStyle(
                                color: white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ]),
                        )
                      ],
                    ),
                  ),
                  Positioned(
                    top: 14,
                    left: 12,
                    child: SvgPicture.asset(
                      divider,
                      color: Colors.grey.shade300,
                    ),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
