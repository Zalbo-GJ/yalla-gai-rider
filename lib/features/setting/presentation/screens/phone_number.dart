import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/custom_app_bar.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/utils/colors.dart';

class ChangePhoneNumber extends StatefulWidget {
  ChangePhoneNumber({
    Key? key,
    // required this.rideRequest,
    // required this.rideOffer,
  }) : super(key: key);

  @override
  _ChangePhoneNumberState createState() => _ChangePhoneNumberState();
}

class _ChangePhoneNumberState extends State<ChangePhoneNumber> {
  final _formKey = GlobalKey<FormState>();
  String _phoneEditingController = "";
  bool checkBoxValue = false;
  bool isPhoneValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Phone Number',
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(left: 32, right: 32),
                child: Column(
                  children: [
                    Text(
                      'Do You want to change your Phone number?',
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(color: Colors.black, fontSize: 24),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20),
                    Text('Your account will be linked to your mobile number',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(color: Colors.black.withOpacity(0.2))),
                  ],
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: 85.w,
                child: IntlPhoneField(
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    focusColor: primaryColor,
                    border: const UnderlineInputBorder(),
                    label: Text("Mobile Number",
                        style: Theme.of(context).textTheme.labelSmall),
                  ),
                  initialCountryCode: 'JO',
                  flagsButtonPadding: const EdgeInsets.all(4),
                  dropdownIconPosition: IconPosition.trailing,
                  flagsButtonMargin:
                      const EdgeInsets.only(right: 20, bottom: 0),
                  dropdownDecoration: BoxDecoration(
                    border: Border.all(color: black.withOpacity(0.4)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  onChanged: (phone) {
                    // Handle phone number changes

                    setState(() {
                      try {
                        isPhoneValid = phone.isValidNumber();
                      } catch (e) {}

                      _phoneEditingController = phone.completeNumber;
                    });
                  },
                ),
              ),
              SizedBox(height: 20),
              CustomButton(
                onPressed: () {
                  // Put your logic here
                },
                borderRadius: 10,
                width: MediaQuery.of(context).size.width * 0.6,
                buttonText: 'Change',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
