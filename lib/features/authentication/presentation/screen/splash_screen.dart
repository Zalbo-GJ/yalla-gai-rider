import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/utils/images.dart';

import '../../../../core/routes/paths.dart' as path;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _redirect();
  }

  Future<void> _redirect() async {
    PermissionStatus status = await Permission.location.request();
    Position position = await Geolocator.getCurrentPosition();
    context.go(path.home);
    // context.go(path.driverArrival);
    context.go(path.onboarding);
    if (!mounted) {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            splashScreenImage, // Replace with your image path
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Opacity(
            opacity: 0.5, // Adjust opacity value as required
            child: Container(
              color: const Color.fromRGBO(0, 0, 0, 1),
            ),
          ),
          Center(
            child: Image.asset(
              yallaGaiLogo, // Replace with your image path
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            bottom: 0,
            child: Image.asset(
                splashBuildingsImage, // Replace with your image path
                fit: BoxFit.contain,
                width: MediaQuery.of(context).size.width),
          ),

          // Add your widgets on top of the background image and overlay here
        ],
      ),
    );
  }
}
