import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_app_bar.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';

import '../../../../core/utils/images.dart';

class RulesAndTerms extends StatelessWidget {
  const RulesAndTerms({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<SettingsItem> items = [
      SettingsItem(
          icon: privacyIcon,
          name: 'Privacy Policy',
          onTap: () {
            context.push(path.privacyPolicy);
          }),
      SettingsItem(
          icon: termsIcon,
          name: 'Terms and Conditions',
          onTap: () {
            context.push(path.termsAndConditions);
          }),
    ];

    return Scaffold(
        appBar: CustomAppBar(
          title: 'Settings',
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (BuildContext context, int index) =>
                      const Divider(),
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListTile(
                      leading: SvgPicture.asset(items[index].icon),
                      title: Text(items[index].name),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                      ),
                      onTap: items[index].onTap,
                    );
                  },
                ),
              ),
            ],
          ),
        ));
  }
}

class SettingsItem {
  final String icon;
  final String name;
  final VoidCallback onTap;

  const SettingsItem(
      {required this.icon, required this.name, required this.onTap});
}
