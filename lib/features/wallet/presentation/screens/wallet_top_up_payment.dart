import 'package:flutter/material.dart';
import '../../../../core/utils/images.dart';
import '../widgets/payment_methods.dart';

class WalletTopUpPayment extends StatefulWidget {
  const WalletTopUpPayment({super.key});

  @override
  State<WalletTopUpPayment> createState() => _WalletTopUpPaymentState();
}

class _WalletTopUpPaymentState extends State<WalletTopUpPayment> {
  final List<dynamic> paymentMethods = [
    ["Mastercard", paymentMastercard, "....  ....  .... 7657"]
  ];

  @override
  Widget build(BuildContext context) {
    return PaymentMethods(paymentMethods: paymentMethods);
  }
}
