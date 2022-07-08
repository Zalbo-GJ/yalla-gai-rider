import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/utils/colors.dart';
import '../../../booking/presentation/widgets/custom_drawer.dart';
import '../../../../core/utils/images.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/routes/paths.dart' as path;
import '../widgets/wallet_app_bar.dart';

class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        drawerScrimColor: Colors.transparent,
        drawer: CustomDrawer(),
        body: ScaffoldBody());
  }
}

class ScaffoldBody extends StatelessWidget {
  ScaffoldBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          WalletAppBar(),
          Stack(
            children: [
              SvgPicture.asset(
                height: 236,
                width: 158,
                walletTicket,
              ),
              Positioned(
                bottom: 8.h,
                left: 16.w,
                child: Text(
                  "0 JOD",
                  selectionColor: white,
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge!
                      .copyWith(fontSize: 40, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.0),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                  buttonText: "Send",
                  borderRadius: 10,
                  height: 6.h,
                  width: 45.w,
                  onPressed: () {
                    context.push(path.walletSend, extra: {"dropOff": false});
                  }),
              SizedBox(height: 8.0),
              CustomButton(
                  borderOnly: true,
                  buttonText: "Top Up",
                  borderRadius: 10,
                  height: 6.h,
                  width: 45.w,
                  onPressed: () {
                    context.push(path.walletTopUp, extra: {"dropOff": false});
                  }),
            ],
          ),
        ],
      ),
    );
  }
}
