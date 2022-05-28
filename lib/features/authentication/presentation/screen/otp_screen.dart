import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';

class OTPScreen extends StatefulWidget {
  final String phoneNumber;

  const OTPScreen({Key? key, required this.phoneNumber}) : super(key: key);

  @override
  _OTPScreenState createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final _otpController = TextEditingController();
  bool enableButton = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: const BackButtonIcon()),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 3.h),
            const EnterOTP(),
            SizedBox(height: 6.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                  'Type in the 4-digit number sent to the number ${widget.phoneNumber}',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Plus Jakarta Sans'),
                  textAlign: TextAlign.center),
            ),
            SizedBox(height: 5.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: PinCodeTextField(
                onChanged: (value) {
                  setState(() {
                    enableButton = value.length == 4;
                  });
                },
                textStyle: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .copyWith(fontSize: 20.sp, color: primaryColor),
                hintCharacter: "X",
                hintStyle: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .copyWith(color: black.withOpacity(0.5), fontSize: 20.sp),
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                controller: _otpController,
                appContext: context,
                length: 4,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.underline,
                  activeColor: primaryColor,
                  selectedColor: Colors.grey,
                  inactiveColor: Colors.grey,
                  disabledColor: Colors.grey,
                  fieldHeight: 54,
                  fieldWidth: 10.w,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(height: 4.h),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text("Didn't recieved OTP?",
                  style: Theme.of(context).textTheme.bodyMedium),
              Gap(
                w: 1.w,
              ),
              Text("Resend OTP",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: Colors.red))
            ]),
            Gap(h: 8.h),
            Center(
              child: CustomButton(
                  buttonText: "Verify",
                  borderRadius: 4,
                  onPressed: enableButton ? onVerfiyPressed : null),
            )
          ],
        ),
      ),
    );
  }

  onVerfiyPressed() {
    context.push(path.setProfile);
  }
}

class EnterOTP extends StatelessWidget {
  const EnterOTP({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: MediaQuery.of(context).size.width - 30.w,
          height: 60,
          color: primaryColor,
          child: Center(
            child: Text(
              'Enter OTP',
              style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  fontWeight: FontWeight.w500, fontFamily: 'Plus Jakarta Sans'),
            ),
          ),
        ),
        Positioned(
          right: 0,
          child: Container(
            width: 30, // adjust the width as per your requirement
            height: 60, // adjust the height as per your requirement
            child: ClipPath(
              clipper: TriangleClipper(),
              child: Container(
                color: Colors.white,
              ),
            ),
          ),
        )
      ],
    );
  }
}

class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height / 2);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(TriangleClipper oldClipper) => false;
}
