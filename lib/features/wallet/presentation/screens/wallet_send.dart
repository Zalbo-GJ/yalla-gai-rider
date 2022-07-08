import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_textfield.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';
import '../../../booking/presentation/widgets/custom_drawer.dart';
import '../widgets/wallet_app_bar.dart';
import '../../../../core/routes/paths.dart' as path;

class WalletSend extends StatefulWidget {
  const WalletSend({super.key});

  @override
  State<WalletSend> createState() => _WalletSendState();
}

class _WalletSendState extends State<WalletSend> {
  int sendAmount = 0;
  List<int> sendAmounts = [5, 10, 15];
  final phoneNumberTextEditingController = TextEditingController();
  String phoneNumber = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      drawerScrimColor: Colors.transparent,
      drawer: CustomDrawer(),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              WalletAppBar(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.all(20.0),
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: black.withOpacity(0.3)),
                    ),
                    child: Center(
                      child: Text("A"),
                    ),
                  ),
                  SvgPicture.asset(
                    dashedLine,
                  ),
                  Container(
                    margin: EdgeInsets.all(20.0),
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: black.withOpacity(0.3)),
                    ),
                    child: Center(
                      child: Text("B"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.0),
              CustomTextField(
                  width: 90.w,
                  borderRadius: 4,
                  hintText: "Enter Phone number",
                  textEditingController: phoneNumberTextEditingController,
                  validator: (value) => null,
                  onChanged: (value) {
                    setState(() {
                      phoneNumber = value;
                    });
                  }),
              SizedBox(height: 15.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () => setState(() {
                      sendAmount = max(0, sendAmount - 1);
                    }),
                    child: Icon(size: 36, Icons.remove_circle),
                  ),
                  Text(
                    "$sendAmount \$",
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                        color: black.withOpacity(0.5)),
                  ),
                  InkWell(
                    onTap: () => setState(() {
                      sendAmount += 1;
                    }),
                    child: Icon(size: 36, Icons.add_circle),
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              Divider(
                height: 5,
                thickness: 1,
                indent: 10.w,
                endIndent: 10.w,
                color: primaryColor,
              ),
              SizedBox(height: 20.0),
              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: sendAmounts.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: CustomButton(
                        borderOnly: true,
                        borderColor: primaryColor,
                        buttonText: "${sendAmounts[index]} \$",
                        borderRadius: 10,
                        height: 4.h,
                        width: 20.w,
                        onPressed: () {
                          setState(() {
                            sendAmount = sendAmounts[index];
                          });
                        }),
                  ),
                ),
                height: 5.h,
              ),
              SizedBox(height: 40.0),
              CustomButton(
                  buttonText: "Pay",
                  borderRadius: 10,
                  height: 6.h,
                  width: 45.w,
                  onPressed: sendAmount > 0 && phoneNumber.isNotEmpty
                      ? () {
                          context.push(
                            path.walletSendPayment,
                          );
                        }
                      : null),
            ],
          ),
        ),
      ),
    );
  }
}
