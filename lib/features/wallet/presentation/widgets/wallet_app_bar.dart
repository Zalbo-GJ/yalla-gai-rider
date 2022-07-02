import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/back_button.dart';
import '../../../../core/utils/images.dart';

class WalletAppBar extends StatefulWidget {
  const WalletAppBar({super.key});

  @override
  State<WalletAppBar> createState() => _WalletAppBarState();
}

class _WalletAppBarState extends State<WalletAppBar> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(
          walletAppBar,
        ),
        Positioned(
            top: 6.h,
            left: 3.w,
            child: SvgBackButton(
              svgImage: SvgPicture.asset(
                width: 36,
                height: 36,
                backButton,
              ),
            )),
      ],
    );
  }
}
