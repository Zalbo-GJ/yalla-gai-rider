import 'package:flutter/material.dart';

import '../../../../core/utils/colors.dart';

class StarRating extends StatefulWidget {
  @override
  _StarRatingState createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  int rating = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment : MainAxisAlignment.spaceAround,
      children: List.generate(5, (index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              rating = index + 1;
            });
          },
          child: Icon(
            size: 35,
            index < rating ? Icons.star : Icons.star_border,
            color: primaryColor,
          ),
        );
      }),
    );
  }
}
