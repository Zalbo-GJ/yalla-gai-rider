<div align="center">

# Yalla Gai Rider

**The passenger app for Yalla Gai: book a ride on the map and pay from your wallet.**

<img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter"> <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart"> <img src="https://img.shields.io/badge/BLoC-00B4AB?style=flat-square" alt="BLoC"> <img src="https://img.shields.io/badge/Google_Maps-4285F4?style=flat-square&logo=googlemaps&logoColor=white" alt="Google Maps">

</div>

<br>

<p align="center"><img src="docs/banner.png" alt="Yalla Gai Rider banner with the app logo and onboarding artwork" width="900"></p>

## About

Yalla Gai is a ride-hailing product with three Flutter apps: this rider app, a driver app, and a [supervisor app](https://github.com/Zalbo-GJ/yalla-gai-supervisor) for the operations team. The rider app handles sign-up with phone verification, booking, choosing pickup and destination on Google Maps, the wallet and profile settings.

## Features

- Phone number sign-up with OTP code entry
- Pick a pickup point and destination on Google Maps, with place search and route lines
- Live location with geolocator and location permissions
- Wallet screen for balance and payments
- Profile and settings, including photo upload
- Offline detection with a retry state

## Run it locally

```bash
git clone https://github.com/Zalbo-GJ/yalla-gai-rider.git
cd yalla-gai-rider
```

Create a `.env` file in the project root:

```bash
GOOGLE_MAPS_API_KEY=your_key
```

```bash
flutter pub get
flutter run
```

## Key decisions

- Each feature is split into `data`, `domain` and `presentation` layers, so screens never talk to the network directly.
- Use cases return `Either<Failure, T>` (dartz), which makes every error path explicit in the BLoCs instead of relying on try/catch.
- Dependencies are registered once in `get_it` and injected, which keeps repositories swappable for tests.
- Shared widgets (buttons, dialogs, shimmer loaders, retry states) live in `core/`, and the supervisor app uses the same set.

## Tech stack

| Layer | Tools |
| --- | --- |
| UI | Flutter, responsive_sizer, shimmer, sliding_up_panel |
| State | flutter_bloc |
| Architecture | Clean architecture (data, domain, presentation), get_it, dartz |
| Navigation | go_router |
| Network | dio, internet_connection_checker |
| Maps | google_maps_flutter, Google Places, flutter_polyline_points, geolocator |

## Project structure

```text
lib/
  core/          routes, DI, error handling, shared widgets
  features/
    authentication/   data / domain / presentation
    booking/          domain / presentation
    wallet/
    profile/
    setting/
```

---

<sub>Built by <a href="https://github.com/Zalbo-GJ">Zalbo</a>.</sub>
