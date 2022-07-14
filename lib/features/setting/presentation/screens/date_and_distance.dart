import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/shared_widgets/custom_app_bar.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';

import '../../../../core/utils/images.dart';

class DateAndDistance extends StatefulWidget {
  @override
  _DateAndDistanceState createState() => _DateAndDistanceState();
}

class _DateAndDistanceState extends State<DateAndDistance> {
  String groupValue = '';
  final border = BorderSide(width: 2, color: primaryColor);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Date and Distances',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(border: Border(bottom: border)),
                  child: Text(
                    'Date and Time',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Gap(),
            buildOption(
                '24- Hr Time',
                SvgPicture.asset(
                  clockIcon,
                )),
            Gap(),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(border: Border(bottom: border)),
                  child: Text(
                    'Distances',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Gap(),
            buildOption(
                'Kilometers',
                SvgPicture.asset(
                  calendarIcon,
                )),
            Divider(),
            buildOption(
                'Miles',
                SvgPicture.asset(
                  calendarTickIcon,
                )),
          ],
        ),
      ),
    );
  }

  Widget buildOption(String title, SvgPicture icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            icon,
            Gap(
              w: 20,
            ),
            Text(
              title,
              style: TextStyle(fontSize: 20),
            )
          ],
        ),
        Radio<String>(
          value: title,
          groupValue: groupValue,
          onChanged: (value) => setState(() => groupValue = value!),
        ),
      ],
    );
  }
}
