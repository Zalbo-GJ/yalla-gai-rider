import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/back_button.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_textfield.dart';
import '../../../../core/shared_widgets/dialog_with_image_builder.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';
import '../widgets/custom_drawer.dart';

class AddCard extends StatefulWidget {
  const AddCard({super.key});

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  final cardNameTextEditingController = TextEditingController();
  final cardNumberTextEditingController = TextEditingController();
  final cardExpiryTextEditingController = TextEditingController();
  final cardCVVTextEditingController = TextEditingController();
  Map<String, dynamic> card = {
    "cardName": "",
    "cardNumber": "",
    "cardExpiry": DateTime,
    "cardCVV": ""
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      drawerScrimColor: Colors.transparent,
      drawer: CustomDrawer(),
      body: Container(
        padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
        height: double.infinity,
        width: double.infinity,
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                  child: Stack(
                    children: [
                      InkWell(
                
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: SvgBackButton(
                            onTap: () => context.pop(),
                            svgImage: SvgPicture.asset(
                              width: 36,
                              height: 36,
                              backButton,
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          "Add New Card",
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(color: black, fontFamily: "Plus Jakarta Sans"),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30.0),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(width: 90.w, cardExample),
                    Gap(),
                    Divider(
                      height: 5,
                      thickness: 1,
                      indent: 5.w,
                      endIndent: 5.w,
                      color: black.withOpacity(0.3),
                    ),
                    Gap(),
                    CustomTextField(
                        width: 70.w,
                        borderRadius: 4,
                        hintText: "Card Name",
                        textColor: greyTextColor,
                        labelColor: primaryColor,
                        textEditingController: cardNameTextEditingController,
                        validator: (value) => null,
                        onChanged: (value) {
                          setState(() {
                            card["cardName"] = value;
                          });
                        }),
                    Gap(),
                    CustomTextField(
                        width: 70.w,
                        isNumber: true,
                        borderRadius: 4,
                        hintText: "Card Number",
                        textColor: greyTextColor,
                        labelColor: primaryColor,
                        textEditingController: cardNumberTextEditingController,
                        validator: (value) => null,
                        onChanged: (value) {
                          setState(() {
                            card["cardNumber"] = value;
                          });
                        }),
                    Gap(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomTextField(
                            width: 30.w,
                            isNumber: true,
                            borderRadius: 4,
                            hintText: "Expiry Date",
                            textColor: greyTextColor,
                            labelColor: primaryColor,
                            textEditingController:
                                cardExpiryTextEditingController,
                            validator: (value) => null,
                            onChanged: (value) {
                              setState(() {
                                card["cardExpiry"] = DateTime.now();
                              });
                            }),
                        Gap(
                          w: 10.w,
                        ),
                        CustomTextField(
                            width: 30.w,
                            isNumber: true,
                            borderRadius: 4,
                            hintText: "CVV",
                            textColor: greyTextColor,
                            labelColor: primaryColor,
                            textEditingController: cardCVVTextEditingController,
                            validator: (value) => null,
                            onChanged: (value) {
                              setState(() {
                                card["cardCVV"] = value;
                              });
                            }),
                      ],
                    ),
                    Gap(),
                    Align(
                      alignment: Alignment.center,
                      child: CustomButton(
                        buttonText: "Add Card",
                        borderRadius: 10,
                        height: 6.h,
                        width: 45.w,
                        onPressed: () {
                          dialogWithImageBuilder(
                              context: context,
                              image: cardAdded,
                              successText:
                                  "Congrats you’ve successfully added your card",
                              buttonText: "Continue",
                              popBackLevel: 2);
                        },
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
