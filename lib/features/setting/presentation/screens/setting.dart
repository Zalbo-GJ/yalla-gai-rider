import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/shared_widgets/custom_app_bar.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/images.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<SettingsItem> items = [
      SettingsItem(
          icon: Icons.phone,
          name: 'Phone Number',
          onTap: () {
            showGeneralDialog(
              barrierDismissible: true,
              barrierLabel: '',
              barrierColor: Colors.black38,
              transitionDuration: Duration(milliseconds: 500),
              pageBuilder: (ctx, anim1, anim2) => AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(phoneConformationImage),
                    Text('Do you want to use a new phone number?'),
                    Gap(),
                    Divider(),
                    Gap(),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomButton(
                          buttonText: 'No',
                          onPressed: () {
                            // Handle 'No' button press
                          },
                          width: MediaQuery.of(context).size.width * 0.8,
                          borderOnly: true,
                          borderRadius: 10,
                        ),
                        Gap(),
                        CustomButton(
                          buttonText: 'Yes',
                          width: MediaQuery.of(context).size.width * 0.8,
                          onPressed: () {
                            context.push(path.changePhoneNumber);
                          },
                          borderRadius: 10,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              transitionBuilder: (ctx, anim1, anim2, child) => BackdropFilter(
                filter: ImageFilter.blur(
                    sigmaX: 4 * anim1.value, sigmaY: 4 * anim1.value),
                child: FadeTransition(
                  child: child,
                  opacity: anim1,
                ),
              ),
              context: context,
            );
          }),
      SettingsItem(
          icon: Icons.language,
          name: 'Language',
          onTap: () {
            context.push(path.languageSetting);
          }),
      SettingsItem(
          icon: Icons.calendar_today,
          name: 'Date and Distances',
          onTap: () {
            context.push(path.dateAndDistanceSetting);
          }),
      SettingsItem(
          icon: Icons.rule,
          name: 'Rules and Terms',
          onTap: () {
            context.push(path.rulesAndTerms);
          }),
    ];

    return Scaffold(
        appBar: CustomAppBar(
          onBackButtonPressed: () {
            context.go(path.home);
          },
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
                      leading: Icon(items[index].icon),
                      title: Text(items[index].name),
                      onTap: items[index].onTap,
                    );
                  },
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(height: 20),
                  CustomButton(
                    buttonText: 'Log Out',
                    borderRadius: 10,
                    width: MediaQuery.of(context).size.width * 0.6,
                    onPressed: () {
                      showGeneralDialog(
                        barrierDismissible: true,
                        barrierLabel: '',
                        barrierColor: Colors.black38,
                        transitionDuration: Duration(milliseconds: 500),
                        pageBuilder: (ctx, anim1, anim2) => AlertDialog(
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Are you sure you want to Log-out',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                  textAlign: TextAlign.center),
                              Gap(),
                              Text(
                                'Logging out your account will loose your data',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(
                                        color: Colors.black.withOpacity(0.4),
                                        fontWeight: FontWeight.normal),
                                textAlign: TextAlign.center,
                              ),
                              Gap(),
                              Divider(),
                              Gap(),
                              Column(
                                children: [
                                  CustomButton(
                                    buttonText: 'No',
                                    onPressed: () {
                                      // Handle 'No' button press
                                      context.pop();
                                    },
                                    width:
                                        MediaQuery.of(context).size.width * 0.8,
                                    borderOnly: true,
                                    borderRadius: 10,
                                  ),
                                  Gap(),
                                  CustomButton(
                                    buttonText: 'Yes',
                                    width:
                                        MediaQuery.of(context).size.width * 0.8,
                                    onPressed: () {
                                      context.push(path.login);
                                    },
                                    borderRadius: 10,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        transitionBuilder: (ctx, anim1, anim2, child) =>
                            BackdropFilter(
                          filter: ImageFilter.blur(
                              sigmaX: 4 * anim1.value, sigmaY: 4 * anim1.value),
                          child: FadeTransition(
                            child: child,
                            opacity: anim1,
                          ),
                        ),
                        context: context,
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  CustomButton(
                    buttonText: 'Delete My Account',
                    borderRadius: 10,
                    borderOnly: true,
                    width: MediaQuery.of(context).size.width * 0.6,
                    onPressed: () {},
                  ),
                  SizedBox(height: 20),
                ],
              )
            ],
          ),
        ));
  }
}

class SettingsItem {
  final IconData icon;
  final String name;
  final VoidCallback onTap;

  const SettingsItem(
      {required this.icon, required this.name, required this.onTap});
}
