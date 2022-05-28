import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/utils/images.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_textfield.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../widgets/image_radio.dart';

class SetProfile extends StatefulWidget {
  const SetProfile({Key? key}) : super(key: key);

  @override
  State<SetProfile> createState() => _SetProfileState();
}

class _SetProfileState extends State<SetProfile> {
  final TextEditingController _fullNameEditingController =
      TextEditingController();
  final TextEditingController _passwordEditingController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();
  File? image;
  final picker = ImagePicker();
  int selectedRadio = 1;

  Future _getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickedFile != null) {
        image = File(pickedFile.path);
      } else {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        centerTitle: true,
        title: Text("Fill Your Profile",
            style: Theme.of(context).textTheme.displayMedium),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(children: [
                        Container(
                          width:
                              140, // adjust the width as per your requirement
                          height:
                              140, // adjust the height as per your requirement
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: black.withOpacity(0.2),
                              width: 2,
                            ),
                          ),
                          child: CircleAvatar(
                            maxRadius: 80,
                            backgroundColor: Colors.white,
                            child: image == null
                                ? SvgPicture.asset(
                                    personIcon,
                                    height: 70,
                                    width: 80,
                                  )
                                : CircleAvatar(
                                    backgroundColor: white,
                                    maxRadius: 80,
                                    backgroundImage: FileImage(
                                      image!,
                                    )),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 15,
                          child: InkWell(
                            onTap: _getImage,
                            child: Container(
                                width: 25,
                                height: 35,
                                child: const Center(
                                  child: Icon(Icons.photo_camera, size: 40),
                                )),
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
            Gap(
              h: 3.h,
            ),
            CustomTextField(
              width: 65.5.w,
              hintText: "Full Name",
              validator: (v) => null,
              textEditingController: _fullNameEditingController,
              borderRadius: 4,
            ),
            Gap(
              h: 4.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ImageRadio(
                  imagePath: selectedRadio == 1
                      ? maleIconSelected
                      : maleIconUnSelected,
                  value: 1,
                  groupValue: selectedRadio,
                  label: "Male",
                  onChanged: (value) {
                    setState(() {
                      selectedRadio = value ?? 0;
                    });
                  },
                ),
                ImageRadio(
                  imagePath: selectedRadio == 2
                      ? femaleIconSelected
                      : femaleIconUnSelected,
                  value: 2,
                  groupValue: selectedRadio,
                  label: "Female",
                  onChanged: (value) {
                    setState(() {
                      selectedRadio = value ?? 1;
                    });
                  },
                ),
              ],
            ),
            CustomTextField(
              isPassword: true,
              width: 65.5.w,
              hintText: "Enter Your Password",
              validator: (v) => null,
              textEditingController: _passwordEditingController,
              borderRadius: 4,
            ),
            Gap(
              h: 6.h,
            ),
            CustomButton(
              height: 55,
              buttonText: "Continue",
              borderRadius: 4,
              onPressed: () {
                context.push(path.home);
              },
            )
          ]),
        ),
      ),
    );
  }
}
