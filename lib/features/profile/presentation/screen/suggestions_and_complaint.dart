import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/gap.dart';
import 'package:yalla_gai_enduser/core/utils/colors.dart';

class SuggestionsAndComplaint extends StatefulWidget {
  const SuggestionsAndComplaint({super.key});

  @override
  State<SuggestionsAndComplaint> createState() =>
      _SuggestionsAndComplaintState();
}

class _SuggestionsAndComplaintState extends State<SuggestionsAndComplaint> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Suggestions and Complaints"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Suggestions",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 2.h,
              ),
              TextField(
                maxLines: 10,
                decoration: InputDecoration(
                  hintText: "Message",
                  hintStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.grey,
                      ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.5.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: primaryColorDark.withOpacity(0.1),
                ),
                width: 100.w,
                child: Row(
                  children: [
                    Icon(Icons.file_present_rounded),
                    Gap(
                      w: 1.w,
                    ),
                    Text("Attach any file or picture")
                  ],
                ),
              ),
              Gap(
                h: 3.h,
              ),
              Text(
                "Complaints",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 2.h,
              ),
              TextField(
                maxLines: 10,
                decoration: InputDecoration(
                  hintText: "Message",
                  hintStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.grey,
                      ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.5.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: primaryColorDark.withOpacity(0.1),
                ),
                width: 100.w,
                child: Row(
                  children: [
                    Icon(Icons.file_present_rounded),
                    Gap(
                      w: 1.w,
                    ),
                    Text("Attach any file or picture")
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
