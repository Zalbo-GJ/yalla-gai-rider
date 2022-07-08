import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/utils/colors.dart';
import '../../../booking/presentation/widgets/custom_drawer.dart';
import '../widgets/wallet_app_bar.dart';

class WalletTopUpTotal extends StatelessWidget {
  const WalletTopUpTotal({
    super.key,
    required this.topUpAmount,
  });

  final int topUpAmount;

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
            SizedBox(height: 40.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "Total Amount: ",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "\$ $topUpAmount.00",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                )
              ],
            ),
            SizedBox(height: 40.0),
            CustomButton(
                buttonText: "Pay",
                borderRadius: 10,
                height: 6.h,
                width: 45.w,
                onPressed: () {
                  context.push(path.walletTopUpPayment);
                }),
          ],
        ),
      ),
    );
  }
}
