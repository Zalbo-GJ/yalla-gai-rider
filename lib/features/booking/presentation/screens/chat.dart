import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/back_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/images.dart';
import '../widgets/message.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final List<String> messages = [
    'how dare you make me wait 😡, i am going to give you 0 star rating',
    'Ok'
  ];
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        Stack(
          children: [
            SvgPicture.asset(
              width: MediaQuery.sizeOf(context).width,
              appBarShape,
            ),
            Positioned(
                top: 6.h,
                left: 3.w,
                child: SvgBackButton(
                  svgImage: SvgPicture.asset(
                    width: 36,
                    height: 36,
                    backButton,
                  ),
                )),
            Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Gap(
                      h: 7.h,
                    ),
                    CircleAvatar(
                      radius: 5.h,
                      backgroundImage: NetworkImage(
                          'https://u4v9n6k3.rocketcdn.me/content/uploads/2021/02/Austin_Daniel.png'),
                    ),
                    Gap(),
                    Text(
                      'Daniel Austin',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 26,
                          fontWeight: FontWeight.w500),
                    )
                  ],
                ))
          ],
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              return Container(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child:
                      Message(message: messages[index], self: index % 2 == 0));
            },
          ),
        ),
        Container(
          color: Color(0xFF0C8C7CC).withOpacity(0.4),
          padding: EdgeInsets.all(16.0),
          child: Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(
                            color: Colors.black.withOpacity(0.2),
                            fontWeight: FontWeight.w300),
                    border: UnderlineInputBorder(
                        borderSide: BorderSide(
                            width: 1, color: Colors.black.withOpacity(0.2))),
                  ),
                ),
              ),
              Gap(
                w: 1.w,
              ),
              InkWell(
                child: SvgPicture.asset(send),
                onTap: () {
                  setState(() {
                    messages.add(controller.text);
                    controller.clear();
                  });
                },
              ),
            ],
          ),
        ),
      ],
    ));
  }
}
