import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/paths.dart' as path;

class Address extends StatefulWidget {
  const Address({super.key});

  @override
  State<Address> createState() => _AddressState();
}

class _AddressState extends State<Address> {
  String editIcon = "assets/images/edit_icon.svg";
  String location_icon = "assets/images/location.svg";
  String leftSquareArrow = "assets/images/arrow-square-left.svg";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Center(
          child: Text(
            "Address",
            style: TextStyle(color: Colors.black),
          ),
        ),
        automaticallyImplyLeading: false,
        leading: TextButton(
          onPressed: () {},
          child: SvgPicture.asset(leftSquareArrow),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const Divider(
                thickness: 0.1,
                color: Color.fromARGB(255, 56, 56, 56),
              ),
              const SizedBox(
                height: 32,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      width: 0.2,
                      color: const Color.fromRGBO(138, 138, 138, 1),
                    )),
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 25,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(location_icon),
                    const SizedBox(
                      width: 22,
                    ),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Home',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Mia Tayilor, Ring road, Tabaz',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.black45,
                            ),
                          )
                        ],
                      ),
                    ),
                    SvgPicture.asset(editIcon)
                  ],
                ),
              ),
              const SizedBox(
                height: 32,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      width: 0.2,
                      color: const Color.fromRGBO(138, 138, 138, 1),
                    )),
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 25,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(location_icon),
                    const SizedBox(
                      width: 22,
                    ),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'College',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Mia Tayilor, Ring road, Tabaz',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.black45,
                            ),
                          )
                        ],
                      ),
                    ),
                    SvgPicture.asset(editIcon)
                  ],
                ),
              ),
              const SizedBox(
                height: 32,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      width: 0.2,
                      color: const Color.fromRGBO(138, 138, 138, 1),
                    )),
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 25,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(location_icon),
                    const SizedBox(
                      width: 22,
                    ),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Office',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Mia Tayilor, Ring road, Tabaz',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.black45,
                            ),
                          )
                        ],
                      ),
                    ),
                    SvgPicture.asset(editIcon)
                  ],
                ),
              ),
              const SizedBox(
                height: 96,
              ),
              OutlinedButton(
                onPressed: () {
                  context.push(path.addAddress);
                },
                style: OutlinedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(0, 128, 0, 1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 22,
                      horizontal: 44,
                    )).copyWith(
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                child: const Text("+ Add New Address"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
