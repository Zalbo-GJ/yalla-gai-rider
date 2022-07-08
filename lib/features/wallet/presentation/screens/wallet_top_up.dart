import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/utils/colors.dart';
import '../../../booking/presentation/widgets/custom_drawer.dart';
import '../widgets/wallet_app_bar.dart';

class WalletTopUp extends StatefulWidget {
  const WalletTopUp({super.key});

  @override
  State<WalletTopUp> createState() => _WalletTopUpState();
}

class _WalletTopUpState extends State<WalletTopUp> {
  int topUpAmount = 0;
  List<int> topUpAmounts = [5, 10, 15];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      drawerScrimColor: Colors.transparent,
      drawer: CustomDrawer(),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            WalletAppBar(),
            Container(
              margin: EdgeInsets.all(20.0),
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: black.withOpacity(0.3)),
              ),
              child: Center(
                child: Text("Top Up"),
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
            SizedBox(height: 15.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () => setState(() {
                    topUpAmount = max(0, topUpAmount - 1);
                  }),
                  child: Icon(size: 36, Icons.remove_circle),
                ),
                Text(
                  "$topUpAmount \$",
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: black.withOpacity(0.5)),
                ),
                InkWell(
                  onTap: () => setState(() {
                    topUpAmount += 1;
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
                itemCount: topUpAmounts.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: CustomButton(
                      borderOnly: true,
                      borderColor: primaryColor,
                      buttonText: "${topUpAmounts[index]} \$",
                      borderRadius: 10,
                      height: 4.h,
                      width: 20.w,
                      onPressed: () {
                        setState(() {
                          topUpAmount = topUpAmounts[index];
                        });
                      }),
                ),
              ),
              height: 5.h,
            ),
            SizedBox(height: 40.0),
            CustomButton(
                buttonText: "Continue",
                borderRadius: 10,
                height: 6.h,
                width: 45.w,
                onPressed: topUpAmount > 0
                    ? () {
                        context.push(path.walletTopUpTotal,
                            extra: {"topUpAmount": topUpAmount});
                      }
                    : null),
          ],
        ),
      ),
    );
  }
}
