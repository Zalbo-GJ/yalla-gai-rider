import 'dart:ui';
import '../../../../core/routes/paths.dart' as path;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/back_button.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/dialog_with_image_builder.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';
import '../../../booking/presentation/widgets/custom_drawer.dart';
import 'payment_method.dart';

class PaymentMethods extends StatefulWidget {
  const PaymentMethods(
      {super.key, required this.paymentMethods, this.successText});

  final String? successText;
  final List<dynamic> paymentMethods;

  @override
  State<PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<PaymentMethods> {
  @override
  void initState() {
    selectedPaymentIndex = widget.paymentMethods.length;
    super.initState();
  }

  late int selectedPaymentIndex;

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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SvgBackButton(
                      svgImage: SvgPicture.asset(
                        width: 36,
                        height: 36,
                        backButton,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Pay",
                      style: Theme.of(context)
                          .textTheme
                          .displayLarge!
                          .copyWith(color: black),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.0),
            Divider(
              height: 5,
              thickness: 1,
              indent: 5.w,
              endIndent: 5.w,
              color: black.withOpacity(0.3),
            ),
            SizedBox(height: 30.0),
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Select the Payment method you want to use.",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.paymentMethods.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                    child: PaymentMethod(
                      paymentImage: widget.paymentMethods[index][1],
                      paymentName: widget.paymentMethods[index][2],
                      onPressed: () {
                        setState(() {
                          selectedPaymentIndex = selectedPaymentIndex != index
                              ? index
                              : widget.paymentMethods.length;
                        });
                      },
                      isSelected: index == selectedPaymentIndex,
                    ),
                  ),
                ),
                SizedBox(height: 30.0),
                Align(
                  alignment: Alignment.center,
                  child: CustomButton(
                    buttonText: "Pay",
                    borderRadius: 10,
                    height: 6.h,
                    width: 45.w,
                    onPressed:
                        widget.paymentMethods.length == selectedPaymentIndex
                            ? null
                            : () {
                                dialogWithImageBuilder(
                                    context: context,
                                    image: banknote,
                                    successText: widget.successText ??
                                        "Congratulations, We have successfully added amount in your wallet!",
                                    buttonText: "Okay");
                              },
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
