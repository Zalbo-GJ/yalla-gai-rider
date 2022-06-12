import 'package:flutter/material.dart';

import '../../../../core/utils/colors.dart';

class HomeDrawerHolder extends StatelessWidget {
  const HomeDrawerHolder({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        margin: const EdgeInsets.only(top: 50),
        decoration: BoxDecoration(
          color: white,
          boxShadow: [
            BoxShadow(
              color: black.withOpacity(0.3), // Shadow color
              spreadRadius: 3, // Spread radius
              blurRadius: 6, // Blur radius
              offset: const Offset(0, 3), // Offset from the container
            ),
          ],
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
        child: IconButton(
          icon: const Icon(Icons.menu, weight: 5, size: 35, color: black),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        ),
      ),
    );
  }
}