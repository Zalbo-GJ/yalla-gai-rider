import 'package:flutter/material.dart';

import '../../../../core/utils/colors.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(indent: 20, endIndent: 20, color: black.withOpacity(0.2));
  }
}
