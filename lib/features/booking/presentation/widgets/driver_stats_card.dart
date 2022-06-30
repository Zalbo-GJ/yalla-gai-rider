import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/gap.dart';
import 'package:yalla_gai_enduser/core/utils/images.dart';

class StatsCard extends StatelessWidget {
  final num rating;
  final num trips;
  final num years;

  const StatsCard({
    Key? key,
    required this.rating,
    this.trips = 0,
    this.years = 0,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    var mediumStyle = Theme.of(context)
        .textTheme
        .bodySmall!
        .copyWith(fontFamily: "Plus Jakarta Sans", fontWeight: FontWeight.bold);
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        SvgPicture.asset(sharpStarIcon),
                        Gap(w: 20),
                        Text('Rating', style: mediumStyle),
                      ],
                    ),
                    Gap(),
                    Row(
                      children: <Widget>[
                        SvgPicture.asset(carIcon),
                        Gap(w: 20),
                        Text('Trips',  style: mediumStyle),
                      ],
                    ),
                    Gap(),
                    Row(
                      children: <Widget>[
                        SvgPicture.asset(timeIcon),
                        Gap(w: 20),
                        Text('Years',  style: mediumStyle),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            VerticalDivider(color: Colors.grey),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: [
                        Text(
                          '$rating Ratings',
                          textAlign: TextAlign.start,
                           style: mediumStyle
                        )
                      ],
                    ),
                    Gap(),
                    Row(
                      children: [
                        Text('$trips Trips', textAlign: TextAlign.start, style: mediumStyle),
                      ],
                    ),
                    Gap(),
                    Row(
                      children: [
                        Text('$years years', textAlign: TextAlign.start, style: mediumStyle),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
