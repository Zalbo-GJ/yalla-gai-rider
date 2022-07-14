import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yalla_gai_enduser/features/booking/presentation/screens/offer_info.dart';
import 'package:yalla_gai_enduser/features/booking/presentation/screens/rides.dart';
import 'package:yalla_gai_enduser/features/profile/presentation/screen/connect_us.dart';
import 'package:yalla_gai_enduser/features/profile/presentation/screen/suggestions_and_complaint.dart';
import 'package:yalla_gai_enduser/features/profile/presentation/screen/tips.dart';
import '../../features/authentication/presentation/screen/choose_mode.dart';
import '../../features/booking/presentation/screens/add_card.dart';
import '../../features/booking/presentation/screens/confirm_page.dart';
import '../../features/booking/presentation/screens/driver_details.dart';
import '../../features/booking/presentation/screens/find_driver.dart';
import '../../features/booking/presentation/screens/pick_up_added.dart';
import '../../features/setting/presentation/screens/date_and_distance.dart';
import '../../features/setting/presentation/screens/language.dart';
import '../../features/setting/presentation/screens/phone_number.dart';
import '../../features/setting/presentation/screens/privacy_policy.dart';
import '../../features/setting/presentation/screens/rules_and_terms.dart';
import '../../features/setting/presentation/screens/setting.dart';
import '../../features/setting/presentation/screens/terms_and_conditions.dart';
import '../../features/wallet/presentation/screens/wallet.dart';
import '../../features/wallet/presentation/screens/wallet_send.dart';
import '../../features/wallet/presentation/screens/wallet_send_payment.dart';
import '../../features/wallet/presentation/screens/wallet_top_up.dart';
import '../../features/wallet/presentation/screens/wallet_top_up_payment.dart';
import '../../features/wallet/presentation/screens/wallet_top_up_total.dart';

import '../../features/authentication/presentation/screen/login_screen.dart';
import '../../features/authentication/presentation/screen/onboarding.dart';
import '../../features/authentication/presentation/screen/otp_screen.dart';
import '../../features/authentication/presentation/screen/set_profile.dart';
import '../../features/authentication/presentation/screen/splash_screen.dart';
import '../../features/authentication/presentation/screen/welcom_screen.dart';
import '../../features/booking/presentation/screens/car_detail.dart';
import '../../features/booking/presentation/screens/chat.dart';
import '../../features/booking/presentation/screens/driver_arrival.dart';
import '../../features/booking/presentation/screens/pick_location.dart';
import '../../features/booking/presentation/screens/user_home.dart';
import '../../features/profile/presentation/screen/add_address.dart';
import '../../features/profile/presentation/screen/address.dart';
import '../../features/profile/presentation/screen/emergency_contact.dart';
import '../../features/profile/presentation/screen/offers.dart';
import '../../features/profile/presentation/screen/profile_fill.dart';
import '../../features/setting/presentation/screens/notifications.dart';
import '../utils/theme.dart';
import 'paths.dart' as path;

class AppRouter extends StatelessWidget {
  late final GoRouter _router;

  AppRouter({Key? key}) : super(key: key) {
    _router = GoRouter(
      initialLocation: path.notification,
      routes: <GoRoute>[
        GoRoute(
          path: path.splash,
          builder: (BuildContext context, GoRouterState state) =>
              const SplashScreen(),
        ),
        GoRoute(
          path: path.onboarding,
          builder: (BuildContext context, GoRouterState state) => Onboarding(),
        ),
        GoRoute(
          path: path.welcome,
          builder: (BuildContext context, GoRouterState state) => WelcomePage(),
        ),
        GoRoute(
          path: path.login,
          builder: (BuildContext context, GoRouterState state) => LoginPage(),
        ),
        GoRoute(
          path: path.otp,
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>;
            return OTPScreen(phoneNumber: extra['phoneNumber']);
          },
        ),
        GoRoute(
          path: path.chooseMode,
          builder: (BuildContext context, GoRouterState state) => ChooseMode(),
        ),
        GoRoute(
          path: path.setProfile,
          builder: (BuildContext context, GoRouterState state) => SetProfile(),
        ),
        GoRoute(
          path: path.home,
          builder: (BuildContext context, GoRouterState state) => UserHome(),
        ),
        GoRoute(
            path: path.pickLocation,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return PickLocation(
                  dropOff: extra['dropOff'] ?? false,
                  source: extra['source'],
                  destination: extra['destination']);
            }),
        GoRoute(
            path: path.pickUpAdded,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return PickUpAdded(
                source: extra['source'],
                destination: extra['destination'],
              );
            }),
        GoRoute(
            path: path.findDriver,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return FindDriver(
                  source: extra['source'], destination: extra['destination']);
            }),
        GoRoute(
          path: path.addCard,
          builder: (BuildContext context, GoRouterState state) => AddCard(),
        ),
        GoRoute(
          path: path.wallet,
          builder: (BuildContext context, GoRouterState state) => Wallet(),
        ),
        GoRoute(
          path: path.walletTopUp,
          builder: (BuildContext context, GoRouterState state) => WalletTopUp(),
        ),
        GoRoute(
          path: path.walletTopUpTotal,
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, int>;
            return WalletTopUpTotal(topUpAmount: extra['topUpAmount']!);
          },
        ),
        GoRoute(
            path: path.walletTopUpPayment,
            builder: (BuildContext context, GoRouterState state) =>
                WalletTopUpPayment()),
        GoRoute(
          path: path.walletSend,
          builder: (BuildContext context, GoRouterState state) => WalletSend(),
        ),
        GoRoute(
            path: path.walletSendPayment,
            builder: (BuildContext context, GoRouterState state) =>
                WalletSendPayment()),
        GoRoute(
            path: path.setting,
            builder: (BuildContext context, GoRouterState state) {
              return const SettingsPage();
            }),
        GoRoute(
            path: path.changePhoneNumber,
            builder: (BuildContext context, GoRouterState state) {
              return ChangePhoneNumber();
            }),
        GoRoute(
            path: path.languageSetting,
            builder: (BuildContext context, GoRouterState state) {
              return ChangeLanguage();
            }),
        GoRoute(
            path: path.dateAndDistanceSetting,
            builder: (BuildContext context, GoRouterState state) {
              return DateAndDistance();
            }),
        GoRoute(
            path: path.rides,
            builder: (BuildContext context, GoRouterState state) {
              return RidesPage();
            }),
        GoRoute(
            path: path.offerInfo,
            builder: (BuildContext context, GoRouterState state) {
              return OfferInfo();
            }),
        GoRoute(
            path: path.suggestionAndComplaints,
            builder: (BuildContext context, GoRouterState state) {
              return SuggestionsAndComplaint();
            }),
        GoRoute(
            path: path.tips,
            builder: (BuildContext context, GoRouterState state) {
              return TipsPage();
            }),
        GoRoute(
            path: path.connectUs,
            builder: (BuildContext context, GoRouterState state) {
              return ConnectUs();
            }),
        GoRoute(
            path: path.rulesAndTerms,
            builder: (BuildContext context, GoRouterState state) {
              return RulesAndTerms();
            }),
        GoRoute(
            path: path.privacyPolicy,
            builder: (BuildContext context, GoRouterState state) {
              return PrivacyPolicy();
            }),
        GoRoute(
            path: path.termsAndConditions,
            builder: (BuildContext context, GoRouterState state) {
              return TermsAndConditions();
            }),
        GoRoute(
          path: path.carDetail,
          builder: (BuildContext context, GoRouterState state) => CarDetail(),
        ),
        GoRoute(
            path: path.confirmBooking,
            builder: (BuildContext context, GoRouterState state) {
              var extra = state.extra as Map<String, dynamic>;
              return ConfirmBooking(
                  source: extra['source'], destination: extra['destination']);
            }),
        GoRoute(
          path: path.editProfile,
          builder: (BuildContext context, GoRouterState state) => ProfileFill(),
        ),
        GoRoute(
          path: path.notification,
          builder: (BuildContext context, GoRouterState state) =>
              NotificationSetting(),
        ),
        GoRoute(
          path: path.address,
          builder: (BuildContext context, GoRouterState state) => Address(),
        ),
        GoRoute(
          path: path.addAddress,
          builder: (BuildContext context, GoRouterState state) => AddAddress(),
        ),
        GoRoute(
          path: path.emergencyContact,
          builder: (BuildContext context, GoRouterState state) =>
              EmergencyContact(),
        ),
        GoRoute(
          path: path.offers,
          builder: (BuildContext context, GoRouterState state) => Offer(),
        ),
        GoRoute(
          path: path.driverArrival,
          builder: (BuildContext context, GoRouterState state) =>
              DriverArrival(),
        ),
        GoRoute(
          path: path.chat,
          builder: (BuildContext context, GoRouterState state) => Chat(),
        ),
        GoRoute(
          path: path.driverDetails,
          builder: (BuildContext context, GoRouterState state) =>
              DriverDetails(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routeInformationProvider: _router.routeInformationProvider,
      routeInformationParser: _router.routeInformationParser,
      routerDelegate: _router.routerDelegate,
      theme: appTheme);
}
