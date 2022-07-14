import 'dart:ui';

import 'package:flutter/material.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_app_bar.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';

class ChangeLanguage extends StatefulWidget {
  @override
  _ChangeLanguageState createState() => _ChangeLanguageState();
}

class _ChangeLanguageState extends State<ChangeLanguage> {
  String groupValue = '';
  final border = BorderSide(width: 2, color: primaryColor);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Language',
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
                    'Suggested',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Gap(),
            buildOption('English'),
            Divider(),
            buildOption('Arabic'),
            Divider(),
          ],
        ),
      ),
    );
  }

  Widget buildOption(String title) {
    return GestureDetector(
      onTap: () {
        setState(() => groupValue = title);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(fontSize: 20),
          ),
          Radio<String>(
            value: title,
            groupValue: groupValue,
            onChanged: (value) => setState(() => groupValue = value!),
          ),
        ],
      ),
    );
  }
}
