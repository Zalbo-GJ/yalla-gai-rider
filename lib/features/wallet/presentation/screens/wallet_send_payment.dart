import 'package:flutter/material.dart';
import '../../../../core/utils/images.dart';
import '../widgets/payment_methods.dart';

class WalletSendPayment extends StatefulWidget {
  const WalletSendPayment({super.key});

  @override
  State<WalletSendPayment> createState() => _WalletSendPaymentState();
}

class _WalletSendPaymentState extends State<WalletSendPayment> {
  final List<dynamic> paymentMethods = [
    ["Mastercard", paymentMastercard, "....  ....  .... 7657"],
    ["Wallet", paymentWallet, "Wallet"]
  ];

  String successText =
      "Congratulations, You have successfully transferred amount from your Account";

  @override
  Widget build(BuildContext context) {
    return PaymentMethods(
      paymentMethods: paymentMethods,
      successText: successText,
    );
  }
}
