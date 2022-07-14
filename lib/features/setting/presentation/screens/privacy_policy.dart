import 'package:flutter/material.dart';
import '../../../../core/shared_widgets/custom_app_bar.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: 'Privacy Policy',
        ),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.black.withOpacity(0.2)),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: Text(
                """At Rideshare, accessible from rideshare.com, one of our main priorities is the privacy of our visitors. This Privacy Policy document contains types of information that is collected and recorded by rideshare and how we use it.\n
If you have additional questions or require more information about our Privacy Policy, do not hesitate to contact us.\n
This Privacy Policy applies only to our online activities and is valid for visitors to our website with regards to the information that they shared and/or collect in rideshare. This policy is not applicable to any information collected offline or via channels other than this website. Our Privacy Policy was created with the help of the Free Privacy Policy Generator.""",
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Colors.black.withOpacity(0.2),
                    fontWeight: FontWeight.normal),
              ),
            )));
  }
}
